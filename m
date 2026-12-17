From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gotson komga KOReader Sync API KoreaderSyncController.kt updateProgress authorization
Date: Thu, 17 Dec 2026 12:34:41 +0000
Message-ID: <603690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603690
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4016)

## [CVE-2026-151098](https://tracker.security.nixos.org/suggestions/by-id/93550) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151098))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:P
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
- Exploit Maturity (E): POC (P)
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

**gotson komga KOReader Sync API KoreaderSyncController.kt updateProgress authorization**
A weakness has been identified in gotson komga up to 1.30.3. This vulnerability affects the function getProgress/updateProgress of the file komga/src/main/kotlin/org/gotson/komga/interfaces/api/kosync/KoreaderSyncController.kt of the component KOReader Sync API. Executing a manipulation can lead to missing authorization. It is possible to launch the attack remotely. The exploit has been made available to the public and could be used for attacks. The researcher claims to have submitted a GHSA on the repository of the project.

### References

- [VDB-457241 | gotson komga KOReader Sync API KoreaderSyncController.kt updateProgress authorization](https://vuldb.com/vuln/457241) (`technical-description`, `vdb-entry`)
- [Submit #1084769 | https://github.com/gotson/ komga <= 1.30.0 Missing Authorization](https://vuldb.com/submit/1084769) (`third-party-advisory`)
- [VDB-457241 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/457241/cti) (`signature`, `permissions-required`)
- [CVE-2026-151098 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-151098) (`third-party-advisory`)
- https://github.com/carfeii/oss/blob/main/komga.md (`exploit`)

## Affected packages

- `komga` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+komga+in%3Atitle))
  - 1.30.3@master
  - 1.24.4@release-26.05
  - 1.30.2@release-26.11

## Affected package maintainers

@GovanifY, @tebriel

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603690
