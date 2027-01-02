From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZoneMinder Event Export Archive Delivery download.php authorization
Date: Sat, 02 Jan 2027 13:47:08 +0000
Message-ID: <610594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610594
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0037)

## [CVE-2026-162935](https://tracker.security.nixos.org/suggestions/by-id/103797) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162935))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): POC (P)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**ZoneMinder Event Export Archive Delivery download.php authorization**
A vulnerability was found in ZoneMinder up to 1.38.6. Affected by this vulnerability is an unknown functionality of the file web/views/download.php of the component Event Export Archive Delivery. Performing a manipulation of the argument file/connkey/export_root results in authorization bypass. The attack may be initiated remotely. The exploit has been made public and could be used. The patch is named 46a9fdd56bcc3945b6d5e8144aa10e8b7b3640c1. Applying a patch is the recommended action to fix this issue.

### References

- [VDB-467974 | ZoneMinder Event Export Archive Delivery download.php authorization](https://vuldb.com/vuln/467974) (`vdb-entry`, `technical-description`)
- [Submit #1154158 | zoneminder 1.38.x Authorization Bypass Through User-Controlled SQL Primary Key](https://vuldb.com/submit/1154158) (`third-party-advisory`)
- [VDB-467974 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/467974/cti) (`permissions-required`, `signature`)
- [CVE-2026-162935 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-162935) (`third-party-advisory`)
- https://github.com/ZoneMinder/zoneminder/ (`product`)
- https://github.com/ZoneMinder/zoneminder/pull/7463 (`patch`, `issue-tracking`)
- https://github.com/ZoneMinder/zoneminder/commit/46a9fdd56bcc3945b6d5e8144aa10e8b7b3640c1 (`patch`)
- https://github.com/PowerBearMeng/Shinobi-WebSocket-Auth-Bypass/blob/main/ZoneMinder-12.10 (`exploit`)

## Affected packages

- `zoneminder` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zoneminder+in%3Atitle))
  - 1.38.6@master
  - 1.38.6@release-26.11

## Affected package maintainers

@peat-psuwit

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610594
