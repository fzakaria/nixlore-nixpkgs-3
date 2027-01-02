From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GPAC MPEG Form Layout Constraint Handlers mpeg4_form.c sv_apply out-of-bounds
Date: Sat, 02 Jan 2027 13:53:58 +0000
Message-ID: <610614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610614
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0056)

## [CVE-2026-163796](https://tracker.security.nixos.org/suggestions/by-id/104313) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163796))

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

**GPAC MPEG Form Layout Constraint Handlers mpeg4_form.c sv_apply out-of-bounds**
A vulnerability was identified in GPAC 26.07.0. This vulnerability affects the function sh_apply/sv_apply of the file src/compositor/mpeg4_form.c of the component MPEG Form Layout Constraint Handlers. Such manipulation leads to out-of-bounds read. The attack can be executed remotely. The exploit is publicly available and might be used. The pull request to fix this issue awaits acceptance.

### References

- https://github.com/gpac/gpac/ (`product`)
- [VDB-468417 | GPAC MPEG Form Layout Constraint Handlers mpeg4_form.c sv_apply out-of-bounds](https://vuldb.com/vuln/468417) (`vdb-entry`, `technical-description`)
- [Submit #1174614 | GPAC  GPAC (libgpac compositor; MPEG-4/VRML Form node constraint handling; MP4Box and gpac CLIs) 26.08-DEV, master HEAD commit 2eb4054f9c8b23ab4a88f312e50de409cebb8067 (2026-12-16) Out-of-bounds Read (stack array index underflow leading to wild](https://vuldb.com/submit/1174614) (`third-party-advisory`)
- [VDB-468417 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/468417/cti) (`permissions-required`, `signature`)
- [CVE-2026-163796 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-163796) (`third-party-advisory`)
- https://github.com/gpac/gpac/pull/4252 (`patch`, `issue-tracking`)
- https://github.com/gpac/gpac/issues/4194 (`issue-tracking`)
- https://github.com/user-attachments/files/36533427/poc.zip (`broken-link`, `exploit`)

## Affected packages

- `gpac` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gpac+in%3Atitle))
  - 26.07.0@master
  - 26.07.0@release-26.11
- `gpac-unstable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gpac-unstable+in%3Atitle))
  - 26.07.0-unstable-2026-12-17@master
  - 26.07.0-unstable-2026-12-17@release-26.11

## Affected package maintainers

@thesn10, @mgdelacroix

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610614
