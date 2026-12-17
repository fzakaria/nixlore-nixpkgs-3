From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: py-vobject vobject.base base.py getLogicalLines algorithmic complexity
Date: Thu, 17 Dec 2026 12:34:46 +0000
Message-ID: <603692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603692
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4018)

## [CVE-2026-150782](https://tracker.security.nixos.org/suggestions/by-id/93600) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150782))

**2.1 LOW** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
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
- Exploit Maturity (E): POC (P)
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

**py-vobject vobject.base base.py getLogicalLines algorithmic complexity**
A security vulnerability has been detected in py-vobject vobject up to 0.9.10. The affected element is the function getLogicalLines of the file vobject/base.py of the component vobject.base. The manipulation of the argument allowQP leads to inefficient algorithmic complexity. The attack may be initiated remotely. Upgrading to version 0.9.11 is sufficient to fix this issue. The identifier of the patch is 8acbb77ab3d6663af21700cb357d4bd2045c03ce. Upgrading the affected component is recommended.

### References

- [VDB-457134 | py-vobject vobject.base base.py getLogicalLines algorithmic complexity](https://vuldb.com/vuln/457134) (`technical-description`, `vdb-entry`)
- [Submit #1121086 | py-vobject vobject 0.9.9 Denial of Service](https://vuldb.com/submit/1121086) (`third-party-advisory`)
- [VDB-457134 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/457134/cti) (`signature`, `permissions-required`)
- [CVE-2026-150782 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-150782) (`third-party-advisory`)
- https://github.com/py-vobject/vobject/ (`product`)
- https://github.com/py-vobject/vobject/pull/182 (`issue-tracking`, `patch`)
- https://github.com/py-vobject/vobject/releases/tag/v0.9.11 (`patch`)
- https://github.com/py-vobject/vobject/commit/8acbb77ab3d6663af21700cb357d4bd2045c03ce (`patch`)

## Affected packages

- `python313Packages.vobject` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vobject+in%3Atitle))
  - 0.9.9@master
  - 0.9.9@release-26.05
  - 0.9.9@release-26.11
- `python314Packages.vobject` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.vobject+in%3Atitle))
  - 0.9.9@master
  - 0.9.9@release-26.05
  - 0.9.9@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603692
