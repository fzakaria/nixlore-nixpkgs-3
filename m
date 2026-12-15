From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Artifex MuJS jsproperty.c itflatten recursion
Date: Tue, 15 Dec 2026 10:13:34 +0000
Message-ID: <602716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602716
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3978)

## [CVE-2026-150743](https://tracker.security.nixos.org/suggestions/by-id/92851) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150743))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:X
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): Not Defined (X)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Artifex MuJS jsproperty.c itflatten recursion**
A security flaw has been discovered in Artifex MuJS up to 1.3.11. Affected is the function itflatten of the file jsproperty.c. The manipulation results in uncontrolled recursion. The attack may be launched remotely. The patch is identified as e9090f1829b31d4d89ea2536a67ac39cf31dba68. Applying a patch is advised to resolve this issue.

### References

- https://artifex.com/ (`product`)
- [VDB-457105 | Artifex MuJS jsproperty.c itflatten recursion](https://vuldb.com/vuln/457105) (`vdb-entry`, `technical-description`)
- [Submit #1115409 | Artifex Software mujs 1.3.11 Uncontrolled Recursion](https://vuldb.com/submit/1115409) (`third-party-advisory`)
- [VDB-457105 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/457105/cti) (`signature`, `permissions-required`)
- [CVE-2026-150743 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-150743) (`third-party-advisory`)
- https://github.com/ArtifexSoftware/mujs/commit/e9090f1829b31d4d89ea2536a67ac39cf31dba68 (`patch`)

## Affected packages

- `mujs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mujs+in%3Atitle))
  - 1.3.6@master
  - 1.3.6@release-26.05
  - 1.3.6@release-26.11
- `python313Packages.mujson` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.mujson+in%3Atitle))
  - 1.4@master
  - 1.4@release-26.05
  - 1.4@release-26.11
- `python314Packages.mujson` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.mujson+in%3Atitle))
  - 1.4@master
  - 1.4@release-26.05
  - 1.4@release-26.11

## Affected package maintainers

@pSub, @Artturin

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602716
