From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gunicorn Dirty Arbiters Streaming client.py DirtyStreamIterator._read_next_chunk information disclosure
Date: Wed, 23 Dec 2026 14:49:29 +0000
Message-ID: <606498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606498
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4147)

## [CVE-2026-157163](https://tracker.security.nixos.org/suggestions/by-id/99729) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-157163))

**5.5 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**gunicorn Dirty Arbiters Streaming client.py DirtyStreamIterator._read_next_chunk information disclosure**
A vulnerability has been found in gunicorn up to 27.0.1. Affected by this vulnerability is the function DirtyStreamIterator._read_next_chunk of the file gunicorn/dirty/client.py of the component Dirty Arbiters Streaming Subsystem. The manipulation leads to information disclosure. The attack is possible to be carried out remotely. The exploit has been disclosed to the public and may be used. The vendor was contacted early about this disclosure but did not respond in any way.

### References

- [VDB-463068 | gunicorn Dirty Arbiters Streaming client.py DirtyStreamIterator._read_next_chunk information disclosure](https://vuldb.com/vuln/463068) (`vdb-entry`, `technical-description`)
- [Submit #1118456 | gunicorn 27.0.1 Information Disclosure](https://vuldb.com/submit/1118456) (`third-party-advisory`)
- [VDB-463068 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/463068/cti) (`permissions-required`, `signature`)
- [CVE-2026-157163 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-157163) (`third-party-advisory`)

## Affected packages

- `python313Packages.gunicorn` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.gunicorn+in%3Atitle))
  - 26.0.0@master
  - 23.0.0@release-26.05
  - 26.0.0@release-26.11
- `python314Packages.gunicorn` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.gunicorn+in%3Atitle))
  - 26.0.0@master
  - 23.0.0@release-26.05
  - 26.0.0@release-26.11

## Affected package maintainers

@getchoo

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606498
