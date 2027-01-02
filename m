From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open5GS AMF amf-sm.c select_ng_binding_action authorization
Date: Sat, 02 Jan 2027 13:50:12 +0000
Message-ID: <610610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610610
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0052)

## [CVE-2026-162553](https://tracker.security.nixos.org/suggestions/by-id/104120) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162553))

**5.5 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N/E:P
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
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
- Modified User Interaction (MUI): None (N)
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

**Open5GS AMF amf-sm.c select_ng_binding_action authorization**
A flaw has been found in Open5GS 2.8.0. This affects the function select_ng_binding_action of the file src/amf/amf-sm.c of the component AMF. Executing a manipulation can lead to incorrect authorization. The attack can be executed remotely. The exploit has been published and may be used. This patch is called 6c13a2bc7d08f070e3918aec3a17824b19ae7700/eb6f0fd465825328ee450a5b557a48278a61cd77. Applying a patch is advised to resolve this issue.

### References

- [VDB-467657 | Open5GS AMF amf-sm.c select_ng_binding_action authorization](https://vuldb.com/vuln/467657) (`vdb-entry`, `technical-description`)
- [Submit #1171367 | Open5GS v2.8.0 Missing Authorization](https://vuldb.com/submit/1171367) (`third-party-advisory`)
- [VDB-467657 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/467657/cti) (`permissions-required`, `signature`)
- https://github.com/open5gs/open5gs/ (`product`)
- [CVE-2026-162553 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-162553) (`third-party-advisory`)
- https://github.com/open5gs/open5gs/issues/5217 (`issue-tracking`)
- https://github.com/open5gs/open5gs/issues/5303 (`issue-tracking`)
- https://github.com/user-attachments/files/36194857/10.zip (`exploit`)
- https://github.com/open5gs/open5gs/commit/eb6f0fd465825328ee450a5b557a48278a61cd77 (`patch`)

## Affected packages

- `open5gs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open5gs+in%3Atitle))
  - 2.8.0@master
  - 2.8.0@release-26.11

## Affected package maintainers

@Bot-wxt1221, @xddxdd

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610610
