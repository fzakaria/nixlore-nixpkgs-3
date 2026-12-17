From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suwayomi Suwayomi-Server Legacy REST Extension API ExtensionController.kt installFile authorization
Date: Thu, 17 Dec 2026 12:35:00 +0000
Message-ID: <603695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603695
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4021)

## [CVE-2026-151157](https://tracker.security.nixos.org/suggestions/by-id/93615) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151157))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:X
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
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
- Modified Privileges Required (MPR): Low (L)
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

**Suwayomi Suwayomi-Server Legacy REST Extension API ExtensionController.kt installFile authorization**
A vulnerability was detected in Suwayomi Suwayomi-Server up to 2.4.2372. The affected element is the function installFile of the file server/src/main/kotlin/suwayomi/tachidesk/manga/controller/ExtensionController.kt of the component Legacy REST Extension API. Performing a manipulation results in incorrect authorization. The attack is possible to be carried out remotely. This product adopts a rolling release strategy to maintain continuous delivery. Therefore, version details for affected or updated releases cannot be specified. The patch is named 97e0444dd126a4789f95ce44ea0213335b7e8b0b. Upgrading the affected component is recommended.

### References

- [VDB-457288 | Suwayomi Suwayomi-Server Legacy REST Extension API ExtensionController.kt installFile authorization](https://vuldb.com/vuln/457288) (`vdb-entry`, `technical-description`)
- [Submit #1122356 | Suwayomi Suwayomi-Server master e2ce828a Code Execution](https://vuldb.com/submit/1122356) (`third-party-advisory`)
- [VDB-457288 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/457288/cti) (`permissions-required`, `signature`)
- [CVE-2026-151157 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-151157) (`third-party-advisory`)
- https://github.com/Suwayomi/Suwayomi-Server/ (`product`)
- https://github.com/Suwayomi/Suwayomi-Server/issues/2434 (`issue-tracking`)
- https://github.com/Suwayomi/Suwayomi-Server/issues/2512 (`issue-tracking`)
- https://github.com/Suwayomi/Suwayomi-Server/releases/tag/v2.4.2372 (`patch`)
- https://github.com/Suwayomi/Suwayomi-Server/commit/97e0444dd126a4789f95ce44ea0213335b7e8b0b (`patch`)

## Affected packages

- `suwayomi-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+suwayomi-server+in%3Atitle))
  - 2.1.1867@master
  - 2.1.1867@release-26.05
  - 2.1.1867@release-26.11

## Affected package maintainers

@RatCornu

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603695
