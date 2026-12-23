From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WeblateOrg weblate UserViewSet views.py get_serializer_class authorization
Date: Wed, 23 Dec 2026 14:49:48 +0000
Message-ID: <606502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606502
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4151)

## [CVE-2026-157076](https://tracker.security.nixos.org/suggestions/by-id/99799) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-157076))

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

**WeblateOrg weblate UserViewSet views.py get_serializer_class authorization**
A vulnerability was found in WeblateOrg weblate 2026.11.2. This issue affects the function get_serializer_class of the file weblate/api/views.py of the component UserViewSet. Performing a manipulation results in incorrect authorization. Remote exploitation of the attack is possible. The exploit has been made public and could be used. Upgrading to version 2026.12 is capable of addressing this issue. The patch is named ab9c55f872ed8e897f900d5b45c8ca89a3ec4e4f. It is suggested to upgrade the affected component.

### References

- [VDB-463006 | WeblateOrg weblate UserViewSet views.py get_serializer_class authorization](https://vuldb.com/vuln/463006) (`vdb-entry`, `technical-description`)
- [Submit #1114522 | Weblate  Weblate 2026.11.2 Information Disclosure (CWE-200 / CWE-863)](https://vuldb.com/submit/1114522) (`third-party-advisory`, `exploit`)
- [VDB-463006 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/463006/cti) (`permissions-required`, `signature`)
- [CVE-2026-157076 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-157076) (`third-party-advisory`)
- https://github.com/WeblateOrg/weblate/ (`product`)
- https://github.com/WeblateOrg/weblate/pull/23111 (`patch`, `issue-tracking`)
- https://github.com/WeblateOrg/weblate/releases/tag/weblate-2026.12 (`patch`)
- https://github.com/WeblateOrg/weblate/commit/ab9c55f872ed8e897f900d5b45c8ca89a3ec4e4f (`patch`)

## Affected packages

- `weblate` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+weblate+in%3Atitle))
  - 2026.9.1@master
  - 2026.6.1@release-26.05
  - 2026.9.1@release-26.11

## Affected package maintainers

@erictapen

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606502
