From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tencent RapidJSON Schema Validation schema.h AppendToken integer overflow
Date: Thu, 17 Dec 2026 12:35:45 +0000
Message-ID: <603703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603703
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4029)

## [CVE-2026-151564](https://tracker.security.nixos.org/suggestions/by-id/93868) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151564))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:X
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): Not Defined (X)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Tencent RapidJSON Schema Validation schema.h AppendToken integer overflow**
A vulnerability was identified in Tencent RapidJSON 1.1.0. The affected element is the function GenericSchemaValidator::AppendToken in the library include/rapidjson/schema.h of the component Schema Validation. The manipulation leads to integer overflow. The attack may be initiated remotely. The pull request to fix this issue awaits acceptance.

### References

- [VDB-457464 | Tencent RapidJSON Schema Validation schema.h AppendToken integer overflow](https://vuldb.com/vuln/457464) (`vdb-entry`, `technical-description`)
- [Submit #1124078 | Tencent RapidJSON 1.1.0 - 297637bc (master) Memory Corruption](https://vuldb.com/submit/1124078) (`third-party-advisory`)
- [VDB-457464 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/457464/cti) (`permissions-required`, `signature`)
- https://github.com/Tencent/rapidjson/ (`product`)
- [CVE-2026-151564 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-151564) (`third-party-advisory`)
- https://github.com/Tencent/rapidjson/pull/2432 (`patch`, `issue-tracking`)

## Affected packages

- `rapidjson` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rapidjson+in%3Atitle))
  - 1.1.0-unstable-2026-11-03@master
  - 1.1.0-unstable-2025-02-05@release-26.05
  - 1.1.0-unstable-2026-11-03@release-26.11

## Affected package maintainers

@tobim, @dotlambda

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603703
