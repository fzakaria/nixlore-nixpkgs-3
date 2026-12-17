From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.shiny: security issues < 1.16.0
Date: Thu, 17 Dec 2026 12:33:09 +0000
Message-ID: <603680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603680
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217123309.z90KkNE3R81aPv_hD2BBaqhsk1DVg1j-g0ca1joWxtw@z>

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4006)

## [CVE-2026-123726](https://tracker.security.nixos.org/suggestions/by-id/93248) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-123726))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N/AU:Y/V:D/RE:M/U:Amber
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Automatable (AU): Yes (Y)
- Value Density (V): Diffuse (D)
- Vulnerability Response Effort (RE): Moderate (M)
- Provider Urgency (U): Amber (Amber)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Recovery (R): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Cross-site WebSocket hijacking in Shiny for Python**
Missing origin validation in WebSockets in the /websocket/ endpoint in Posit Shiny for Python allows a remote unauthenticated attacker to open an application session from an unrelated origin and invoke server-side callbacks via a cross-origin WebSocket connection opened by a page the victim visits.

### References

- https://trust.posit.co (`vendor-advisory`)
- [PSA-2026-0006 - Posit security announcement](https://docs.posit.co/announcements/posts/PSA-2026-0006.html) (`vendor-advisory`)

## [CVE-2026-123728](https://tracker.security.nixos.org/suggestions/by-id/94138) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-123728))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N/AU:Y/V:D/RE:M/U:Amber
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Automatable (AU): Yes (Y)
- Value Density (V): Diffuse (D)
- Vulnerability Response Effort (RE): Moderate (M)
- Provider Urgency (U): Amber (Amber)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Recovery (R): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Arbitrary file read via file input datapath in Shiny for Python**
Improper limitation of a pathname to a restricted directory ('path traversal') in the ui.input_file file input in Posit Shiny for Python 0.2.1 before 1.10.0 allows a remote unauthenticated attacker to read any file readable by the application process via a crafted datapath value supplied in a WebSocket input message.

### References

- [PSA-2026-0008 - Posit security announcement](https://docs.posit.co/announcements/posts/PSA-2026-0008.html) (`vendor-advisory`)
- https://github.com/posit-dev/py-shiny/security/advisories/GHSA-74pg-mp2r-j78f (`vendor-advisory`)

## [CVE-2026-123729](https://tracker.security.nixos.org/suggestions/by-id/93341) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-123729))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N/AU:Y/V:D/RE:M/U:Amber
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Automatable (AU): Yes (Y)
- Value Density (V): Diffuse (D)
- Vulnerability Response Effort (RE): Moderate (M)
- Provider Urgency (U): Amber (Amber)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Recovery (R): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Arbitrary file read via file input datapath in Shiny for R**
Improper limitation of a pathname to a restricted directory ('path traversal') in the fileInput file input in Posit Shiny for R 0.1.5 before 1.16.0 allows a remote unauthenticated attacker to read any file readable by the R process via a crafted datapath value supplied in a WebSocket input message.

### References

- https://trust.posit.co/updates (`vendor-advisory`)
- [Shiny for R 1.16.0 release notes](https://cran.r-project.org/web/packages/shiny/news/news.html) (`release-notes`)
- [PSA-2026-0009 - Posit security announcement](https://docs.posit.co/announcements/posts/PSA-2026-0009.html) (`vendor-advisory`)

## [CVE-2026-123725](https://tracker.security.nixos.org/suggestions/by-id/93399) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-123725))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N/AU:Y/V:D/RE:M/U:Amber
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Automatable (AU): Yes (Y)
- Value Density (V): Diffuse (D)
- Vulnerability Response Effort (RE): Moderate (M)
- Provider Urgency (U): Amber (Amber)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Recovery (R): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Cross-site WebSocket hijacking in Shiny for R**
Origin validation error in the WebSocket handshake in Posit Shiny for R before 1.16.0 allows a remote unauthenticated attacker to open a fully functional application session from an unrelated origin and drive its inputs via a cross-origin WebSocket connection opened by a page the victim visits.

### References

- https://trust.posit.co/updates (`vendor-advisory`)
- [Shiny for R 1.16.0 release notes](https://cran.r-project.org/web/packages/shiny/news/news.html) (`release-notes`)
- [PSA-2026-0005 - Posit security announcement](https://docs.posit.co/announcements/posts/PSA-2026-0005.html) (`vendor-advisory`)

## Affected packages

- `python313Packages.shiny` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.shiny+in%3Atitle))
  - 1.7.0@master
  - 1.5.1@release-26.05
  - 1.7.0@release-26.11
- `python314Packages.shiny` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.shiny+in%3Atitle))
  - 1.7.0@master
  - 1.5.1@release-26.05
  - 1.7.0@release-26.11

## Affected package maintainers

@Sigmanificient

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603680
