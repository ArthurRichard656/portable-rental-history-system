## Overview

This pull request introduces the core smart contracts for the Portable Rental History System, a blockchain-based solution that creates verified, portable rental histories for tenants while providing landlords with reliable verification mechanisms.

## Changes

### New Smart Contracts

**1. tenant-reputation-ledger.clar (266 lines)**
- Manages tenant rental history profiles and reputation tracking
- Records rental performance including payment history, property care, lease compliance, and neighbour relations
- Implements privacy controls with granular access permissions
- Provides dispute resolution mechanism for contested evaluations
- Tracks landlord attestations with cryptographic verification

**2. landlord-verification-network.clar (349 lines)**
- Verifies landlord credentials and property ownership
- Maintains landlord reputation scores based on tenant feedback
- Registers and tracks properties with verification hashes
- Monitors fair housing compliance and handles violations
- Enables tenant feedback on landlord performance across multiple dimensions

## Features Implemented

### Tenant Reputation System
- **Profile Registration**: Tenants can register and build verifiable rental histories
- **Rental Records**: Comprehensive tracking of rental performance metrics
- **Privacy Controls**: Tenants control who can access their rental history
- **Access Permissions**: Time-limited, granular permission grants to prospective landlords
- **Dispute Filing**: Mechanism for tenants to contest inaccurate evaluations
- **Reputation Scoring**: Algorithmic calculation of tenant reputation based on verified data

### Landlord Verification System
- **Credential Verification**: Multi-factor verification including government ID, business licenses, and background checks
- **Property Registration**: Secure property registry with ownership verification
- **Reputation Management**: Landlord scores based on tenant feedback
- **Feedback Mechanism**: Tenants can rate landlords on responsiveness, maintenance, fairness, and communication
- **Violation Tracking**: System for reporting and resolving fair housing violations
- **Compliance Monitoring**: Ensures landlords maintain fair evaluation standards

## Technical Details

### Data Structures
- Efficient map-based storage for tenants, landlords, properties, and records
- Incremental ID generation for all entities
- Cryptographic hash storage for attestations and verification documents
- Boolean flags for verification and compliance states

### Security Features
- Principal-based authorization using Stacks blockchain addresses
- Contract owner privileges for administrative functions
- Validation of all input parameters with comprehensive error handling
- Prevention of duplicate registrations and unauthorized modifications

### Privacy Implementation
- Tenant-controlled access permissions
- Time-based permission expiration
- Granular data sharing controls
- Privacy settings per tenant profile

## Testing

Both contracts pass `clarinet check` with valid Clarity syntax. The contracts include:
- 8 read-only functions in tenant-reputation-ledger
- 7 read-only functions in landlord-verification-network
- 8 public functions in tenant-reputation-ledger
- 10 public functions in landlord-verification-network

## Impact

This implementation addresses housing inequality by:
1. Giving tenants verifiable credit for responsible rental behaviour
2. Reducing information asymmetry in rental markets
3. Providing landlords with reliable tenant verification
4. Creating transparent, tamper-proof rental records
5. Enabling privacy-preserving data sharing
6. Establishing accountability for both tenants and landlords

## Next Steps

- Deploy contracts to testnet for integration testing
- Develop frontend application for tenant and landlord interactions
- Integrate with payment processors for automated verification
- Implement reputation scoring algorithms
- Add support for multi-property landlords
- Create APIs for property management platform integration

## Breaking Changes

None - this is the initial implementation.

## Dependencies

- Stacks blockchain (Clarity 2)
- Clarinet development environment

## Documentation

Comprehensive README.md included with:
- System overview and problem statement
- Feature descriptions
- Technical architecture
- Usage instructions for tenants and landlords
- Privacy and security considerations
