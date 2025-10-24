;; Tenant Reputation Ledger Smart Contract
;; Manages verified rental performance records and tenant reputation

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-unauthorized (err u102))
(define-constant err-already-exists (err u103))
(define-constant err-invalid-data (err u104))
(define-constant err-privacy-violation (err u105))
(define-constant err-dispute-active (err u106))

;; Data Variables
(define-data-var next-tenant-id uint u1)
(define-data-var next-record-id uint u1)
(define-data-var next-dispute-id uint u1)

;; Data Maps

;; Tenant profiles
(define-map tenants
  { tenant-address: principal }
  {
    tenant-id: uint,
    created-at: uint,
    total-records: uint,
    privacy-enabled: bool,
    reputation-score: uint
  }
)

;; Rental records
(define-map rental-records
  { record-id: uint }
  {
    tenant-address: principal,
    landlord-address: principal,
    property-id: (string-ascii 64),
    start-date: uint,
    end-date: uint,
    on-time-payments: uint,
    late-payments: uint,
    property-care-score: uint,
    lease-compliance-score: uint,
    neighbour-relations-score: uint,
    attestation-hash: (string-ascii 64),
    verified: bool,
    created-at: uint
  }
)

;; Privacy permissions
(define-map access-permissions
  { tenant-address: principal, requester-address: principal }
  {
    can-view: bool,
    granted-at: uint,
    expires-at: uint
  }
)

;; Dispute records
(define-map disputes
  { dispute-id: uint }
  {
    record-id: uint,
    disputer: principal,
    reason: (string-ascii 256),
    status: (string-ascii 20),
    filed-at: uint,
    resolved-at: (optional uint)
  }
)

;; Read-only functions

(define-read-only (get-tenant-profile (tenant-address principal))
  (ok (map-get? tenants { tenant-address: tenant-address }))
)

(define-read-only (get-rental-record (record-id uint))
  (ok (map-get? rental-records { record-id: record-id }))
)

(define-read-only (check-access-permission (tenant-address principal) (requester-address principal))
  (let ((permission (map-get? access-permissions { tenant-address: tenant-address, requester-address: requester-address })))
    (match permission
      perm (ok (get can-view perm))
      (ok false)
    )
  )
)

(define-read-only (get-dispute (dispute-id uint))
  (ok (map-get? disputes { dispute-id: dispute-id }))
)

(define-read-only (calculate-reputation-score (tenant-address principal))
  (let ((tenant (unwrap! (map-get? tenants { tenant-address: tenant-address }) (err err-not-found))))
    (ok (get reputation-score tenant))
  )
)

;; Public functions

(define-public (register-tenant)
  (let ((tenant-id (var-get next-tenant-id)))
    (asserts! (is-none (map-get? tenants { tenant-address: tx-sender })) err-already-exists)
    (map-set tenants
      { tenant-address: tx-sender }
      {
        tenant-id: tenant-id,
        created-at: stacks-block-height,
        total-records: u0,
        privacy-enabled: true,
        reputation-score: u100
      }
    )
    (var-set next-tenant-id (+ tenant-id u1))
    (ok tenant-id)
  )
)

(define-public (add-rental-record 
  (tenant-address principal)
  (property-id (string-ascii 64))
  (start-date uint)
  (end-date uint)
  (on-time-payments uint)
  (late-payments uint)
  (property-care-score uint)
  (lease-compliance-score uint)
  (neighbour-relations-score uint)
  (attestation-hash (string-ascii 64))
)
  (let (
    (record-id (var-get next-record-id))
    (tenant (unwrap! (map-get? tenants { tenant-address: tenant-address }) err-not-found))
  )
    (asserts! (> end-date start-date) err-invalid-data)
    (asserts! (<= property-care-score u100) err-invalid-data)
    (asserts! (<= lease-compliance-score u100) err-invalid-data)
    (asserts! (<= neighbour-relations-score u100) err-invalid-data)
    
    (map-set rental-records
      { record-id: record-id }
      {
        tenant-address: tenant-address,
        landlord-address: tx-sender,
        property-id: property-id,
        start-date: start-date,
        end-date: end-date,
        on-time-payments: on-time-payments,
        late-payments: late-payments,
        property-care-score: property-care-score,
        lease-compliance-score: lease-compliance-score,
        neighbour-relations-score: neighbour-relations-score,
        attestation-hash: attestation-hash,
        verified: true,
        created-at: stacks-block-height
      }
    )
    
    (map-set tenants
      { tenant-address: tenant-address }
      (merge tenant { total-records: (+ (get total-records tenant) u1) })
    )
    
    (var-set next-record-id (+ record-id u1))
    (ok record-id)
  )
)

(define-public (grant-access-permission (requester-address principal) (duration uint))
  (let ((tenant (unwrap! (map-get? tenants { tenant-address: tx-sender }) err-not-found)))
    (map-set access-permissions
      { tenant-address: tx-sender, requester-address: requester-address }
      {
        can-view: true,
        granted-at: stacks-block-height,
        expires-at: (+ stacks-block-height duration)
      }
    )
    (ok true)
  )
)

(define-public (revoke-access-permission (requester-address principal))
  (let ((tenant (unwrap! (map-get? tenants { tenant-address: tx-sender }) err-not-found)))
    (map-set access-permissions
      { tenant-address: tx-sender, requester-address: requester-address }
      {
        can-view: false,
        granted-at: stacks-block-height,
        expires-at: stacks-block-height
      }
    )
    (ok true)
  )
)

(define-public (update-privacy-settings (privacy-enabled bool))
  (let ((tenant (unwrap! (map-get? tenants { tenant-address: tx-sender }) err-not-found)))
    (map-set tenants
      { tenant-address: tx-sender }
      (merge tenant { privacy-enabled: privacy-enabled })
    )
    (ok true)
  )
)

(define-public (file-dispute (record-id uint) (reason (string-ascii 256)))
  (let (
    (dispute-id (var-get next-dispute-id))
    (record (unwrap! (map-get? rental-records { record-id: record-id }) err-not-found))
  )
    (asserts! (is-eq tx-sender (get tenant-address record)) err-unauthorized)
    
    (map-set disputes
      { dispute-id: dispute-id }
      {
        record-id: record-id,
        disputer: tx-sender,
        reason: reason,
        status: "pending",
        filed-at: stacks-block-height,
        resolved-at: none
      }
    )
    
    (var-set next-dispute-id (+ dispute-id u1))
    (ok dispute-id)
  )
)

(define-public (resolve-dispute (dispute-id uint) (resolution (string-ascii 20)))
  (let ((dispute (unwrap! (map-get? disputes { dispute-id: dispute-id }) err-not-found)))
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (is-eq (get status dispute) "pending") err-invalid-data)
    
    (map-set disputes
      { dispute-id: dispute-id }
      (merge dispute {
        status: resolution,
        resolved-at: (some stacks-block-height)
      })
    )
    (ok true)
  )
)

(define-public (update-reputation-score (tenant-address principal) (new-score uint))
  (let ((tenant (unwrap! (map-get? tenants { tenant-address: tenant-address }) err-not-found)))
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (<= new-score u100) err-invalid-data)
    
    (map-set tenants
      { tenant-address: tenant-address }
      (merge tenant { reputation-score: new-score })
    )
    (ok true)
  )
)

;; title: tenant-reputation-ledger
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

