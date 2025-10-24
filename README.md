# Portable Rental History System

A blockchain-based solution for creating verified, portable rental histories that empower tenants and inform landlords.

## Overview

The Portable Rental History System addresses housing inequality by providing responsible tenants with verifiable credit for their positive rental behaviour. This system creates transparent, tamper-proof rental records that tenants can use when applying for new housing, reducing barriers for good tenants while helping landlords make informed decisions.

## Problem Statement

Traditional rental markets suffer from information asymmetry. Good tenants often struggle to prove their rental history, especially when moving to new cities or after experiencing housing instability. Meanwhile, landlords lack reliable mechanisms to verify tenant claims and must rely on potentially biased or incomplete references.

## Solution

Our system leverages blockchain technology to create immutable, verifiable rental histories that:

- **Empower Tenants**: Build portable reputation that follows them throughout their rental journey
- **Inform Landlords**: Access verified rental performance data to make confident leasing decisions
- **Reduce Discrimination**: Create objective, verifiable records that reduce bias in the application process
- **Protect Privacy**: Give tenants control over who can access their rental history

## Core Features

### Tenant Reputation Ledger
- Verified rental performance records including on-time payments
- Property care documentation
- Lease compliance tracking
- Neighbour relations assessment
- Landlord attestations with supporting documentation
- Privacy controls for selective disclosure
- Reference sharing permissions management
- Dispute resolution for contested evaluations
- Integration with payment processors and background check services

### Landlord Verification Network
- Landlord credential verification system
- Property ownership verification
- Reputation tracking for fair and accurate evaluations
- Anti-discrimination safeguards
- Quality standards enforcement
- Tenant feedback on landlord behaviour
- Property condition accuracy monitoring
- Fair housing compliance tracking

## Technical Architecture

### Smart Contracts

1. **tenant-reputation-ledger.clar**
   - Manages tenant rental history records
   - Handles landlord attestations and verifications
   - Controls privacy and sharing permissions
   - Processes dispute resolution

2. **landlord-verification-network.clar**
   - Verifies landlord credentials
   - Tracks landlord reputation scores
   - Manages property ownership verification
   - Handles tenant feedback and compliance monitoring

### Technology Stack
- **Blockchain**: Stacks blockchain using Clarity smart contracts
- **Development**: Clarinet for local development and testing
- **Language**: Clarity for smart contract logic

## Benefits

### For Tenants
- Portable, verifiable rental history
- Credit for responsible behaviour
- Reduced application barriers
- Privacy control over personal data
- Dispute resolution mechanisms

### For Landlords
- Access to verified tenant histories
- Reduced risk in tenant selection
- Streamlined application process
- Protection against fraud
- Fair and objective evaluation tools

### For the Housing Market
- Reduced information asymmetry
- Increased market efficiency
- Lower discrimination potential
- Improved tenant-landlord relationships
- Better housing access for responsible renters

## Getting Started

### Prerequisites
- Clarinet installed
- Stacks wallet for transactions
- Basic understanding of Clarity smart contracts

### Installation

```bash
# Clone the repository
git clone https://github.com/ArthurRichard656/portable-rental-history-system.git

# Navigate to project directory
cd portable-rental-history-system

# Check contract syntax
clarinet check

# Run tests
clarinet test
```

### Development

```bash
# Create a new contract
clarinet contract new <contract-name>

# Check contracts
clarinet check

# Run local devnet
clarinet integrate
```

## Usage

### For Tenants
1. Create a rental history profile
2. Request landlord attestations after lease completion
3. Grant permission to prospective landlords to view history
4. Manage privacy settings and data sharing

### For Landlords
1. Complete verification process
2. Register properties
3. Submit tenant attestations with documentation
4. Access verified tenant histories during application review
5. Maintain fair evaluation standards

## Privacy & Security

- Tenant data is encrypted and controlled by the tenant
- Selective disclosure allows sharing specific information
- Blockchain immutability prevents tampering
- Dispute resolution protects against false reports
- Compliance with fair housing regulations

## Roadmap

- [ ] Core smart contract deployment
- [ ] Integration with payment processors
- [ ] Mobile application for tenants and landlords
- [ ] Partnership with property management platforms
- [ ] Expanded verification mechanisms
- [ ] Multi-jurisdiction support

## Contributing

Contributions are welcome! Please read our contributing guidelines before submitting pull requests.

## License

This project is licensed under the MIT License.

## Contact

For questions, feedback, or partnership opportunities, please open an issue or contact the project maintainers.

## Acknowledgments

Built to address housing inequality and empower responsible tenants with the credit they deserve.
