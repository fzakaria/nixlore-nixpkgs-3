From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: siyuan: security issues < 3.9.0
Date: Thu, 17 Dec 2026 12:31:57 +0000
Message-ID: <603675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603675
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4001)

## [CVE-2026-151503](https://tracker.security.nixos.org/suggestions/by-id/93125) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151503))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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
- Exploit Maturity (E): Not Defined (X)

**SiYuan before 3.9.0 Information Disclosure via Attribute View FieldCalc**
SiYuan before 3.9.0 contains an information disclosure vulnerability that allows publish readers to view password-protected row values through database field calculations. Attackers can read calculation results in published attribute views that include protected rows, even when those rows are filtered from the response.

### References

- [GitHub Security Advisory (GHSA-xw5x-prh9-x42g)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-xw5x-prh9-x42g) (`vendor-advisory`)
- [Patch Commit](https://github.com/siyuan-note/siyuan/commit/0507647f3a1b04183c28fad8539cdc55a70d638b) (`patch`)
- [VulnCheck Advisory: SiYuan before 3.9.0 Information Disclosure via Attribute View FieldCalc](https://www.vulncheck.com/advisories/siyuan-before-3.9.0-information-disclosure-via-attribute-view-fieldcalc) (`third-party-advisory`)

## [CVE-2026-151500](https://tracker.security.nixos.org/suggestions/by-id/93147) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151500))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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
- Exploit Maturity (E): Not Defined (X)

**SiYuan before 3.9.0 Code Execution via Unconfirmed shell.openPath File Links**
SiYuan before 3.9.0 contains a code execution vulnerability that allows attackers to run bundled executables by luring users into clicking file links in imported documents. Attackers can craft documents whose links invoke shell.openPath without type checks or confirmation, executing code with the user's privileges.

### References

- [GitHub Security Advisory (GHSA-4q6r-c45x-2256)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-4q6r-c45x-2256) (`vendor-advisory`)
- [Patch Commit](https://github.com/siyuan-note/siyuan/commit/0507647f3a1b04183c28fad8539cdc55a70d638b) (`patch`)
- [VulnCheck Advisory: SiYuan before 3.9.0 Code Execution via Unconfirmed shell.openPath File Links](https://www.vulncheck.com/advisories/siyuan-before-3.9.0-code-execution-via-unconfirmed-shell-openpath-file-links) (`third-party-advisory`)

## [CVE-2026-151502](https://tracker.security.nixos.org/suggestions/by-id/93148) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151502))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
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
- Exploit Maturity (E): Not Defined (X)

**SiYuan before 3.9.0 Information Disclosure via Save-Path Resolvers**
SiYuan before 3.9.0 contains an information disclosure vulnerability that allows anonymous publish readers to retrieve notebook save-path configuration by querying save-path resolvers lacking authorization. Attackers can query the document, reference, and shorthand save-path resolvers to learn administrator-configured destinations for disabled or password-protected notebooks.

### References

- [GitHub Security Advisory (GHSA-8pp2-mw8p-fjc8)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-8pp2-mw8p-fjc8) (`vendor-advisory`)
- [Patch Commit](https://github.com/siyuan-note/siyuan/commit/0507647f3a1b04183c28fad8539cdc55a70d638b) (`patch`)
- [VulnCheck Advisory: SiYuan before 3.9.0 Information Disclosure via Save-Path Resolvers](https://www.vulncheck.com/advisories/siyuan-before-3.9.0-information-disclosure-via-save-path-resolvers) (`third-party-advisory`)

## [CVE-2026-151504](https://tracker.security.nixos.org/suggestions/by-id/93235) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151504))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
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
- Exploit Maturity (E): Not Defined (X)

**SiYuan before 3.9.0 Improper Access Control via Disabled Child Block Assets**
SiYuan before 3.9.0 contains an improper access control vulnerability that allows publish readers to list and read attachments referenced only by blocks excluded from publishing. Attackers with publish reader access to an otherwise accessible document can enumerate document images and fetch attachments from unpublished blocks, exposing restricted content.

### References

- [GitHub Security Advisory (GHSA-43xr-7mwv-34j2)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-43xr-7mwv-34j2) (`vendor-advisory`)
- [Patch Commit](https://github.com/siyuan-note/siyuan/commit/0507647f3a1b04183c28fad8539cdc55a70d638b) (`patch`)
- [VulnCheck Advisory: SiYuan before 3.9.0 Improper Access Control via Disabled Child Block Assets](https://www.vulncheck.com/advisories/siyuan-before-3.9.0-improper-access-control-via-disabled-child-block-assets) (`third-party-advisory`)

## [CVE-2026-151505](https://tracker.security.nixos.org/suggestions/by-id/93673) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151505))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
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
- Exploit Maturity (E): Not Defined (X)

**SiYuan before 3.9.0 Unbounded Storage Consumption via Encrypted Notebook Archive Import**
SiYuan before 3.9.0 contains an uncontrolled resource consumption vulnerability that allows attackers to exhaust workspace storage by supplying encrypted notebook archives that are expanded before password verification. Attackers can induce an administrator to recover a crafted archive, causing extracted data to fill disk space and persist even after the import fails.

### References

- [GitHub Security Advisory (GHSA-m696-vrhm-gjxc)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-m696-vrhm-gjxc) (`vendor-advisory`)
- [Patch Commit](https://github.com/siyuan-note/siyuan/commit/0507647f3a1b04183c28fad8539cdc55a70d638b) (`patch`)
- [VulnCheck Advisory: SiYuan before 3.9.0 Unbounded Storage Consumption via Encrypted Notebook Archive Import](https://www.vulncheck.com/advisories/siyuan-before-3.9.0-unbounded-storage-consumption-via-encrypted-notebook-archive-import) (`third-party-advisory`)

## [CVE-2026-151501](https://tracker.security.nixos.org/suggestions/by-id/93741) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151501))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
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
- Exploit Maturity (E): Not Defined (X)

**SiYuan before 3.9.0 Information Disclosure via docInfo.attrViews in Published Documents**
SiYuan before 3.9.0 contains an information disclosure vulnerability that allows anonymous publish readers to discover hidden databases through docInfo.attrViews metadata. Attackers can obtain the name and ID of databases hosted only in unlisted documents and request them by ID to read their rows.

### References

- [GitHub Security Advisory (GHSA-w28h-rwp4-cpfq)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-w28h-rwp4-cpfq) (`vendor-advisory`)
- [Patch Commit](https://github.com/siyuan-note/siyuan/commit/0507647f3a1b04183c28fad8539cdc55a70d638b) (`patch`)
- [VulnCheck Advisory: SiYuan before 3.9.0 Information Disclosure via docInfo.attrViews in Published Documents](https://www.vulncheck.com/advisories/siyuan-before-3.9.0-information-disclosure-via-docinfo-attrviews-in-published-documents) (`third-party-advisory`)

## Affected packages

- `siyuan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+siyuan+in%3Atitle))
  - 3.8.2@master
  - 3.7.3@release-26.05
  - 3.8.2@release-26.11

## Affected package maintainers

@L-Trump, @mtul0729, @TomaSajt

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603675
