From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediawiki: security issues < 1.46.5, < 1.45.9
Date: Thu, 17 Dec 2026 09:59:14 +0000
Message-ID: <603614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603614
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3981)

## [CVE-2026-151279](https://tracker.security.nixos.org/suggestions/by-id/95523) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151279))

**4.8 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:A/VC:N/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**XSS on Webkit-based browsers by bypassing animate href filter using SVGs**
Improper Neutralization of Input During Web Page Generation ('Cross-site Scripting') vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files includes/Upload/UploadVerification.php, includes/upload/UploadBase.php, includes/upload/UploadVerification.php. This issue affects MediaWiki: from 1.43.0 before 1.43.14, from 1.45.0 before 1.45.9, from 1.46.0 before 1.46.5, from 1.47.0 before 1.47.1.

### References

- https://phabricator.wikimedia.org/T442600
- https://gerrit.wikimedia.org/r/q/Ie38644a99932e93ebf2ac25c1fba89cdf9fffccc

## [CVE-2026-151288](https://tracker.security.nixos.org/suggestions/by-id/95115) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151288))

**5.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:A/VC:N/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**MediaWiki core: pages served through Special:MyLanguage have no X-Frame-Options, so edit forms and Special:UserRights can be framed**
Vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files includes/Actions/ActionEntryPoint.php, includes/actions/ActionEntryPoint.php. This issue affects MediaWiki: from 1.43.0 before 1.43.14, from 1.45.0 before 1.45.9, from 1.46.0 before 1.46.5, from 1.47.0 before 1.47.1.

### References

- https://phabricator.wikimedia.org/T445053
- https://gerrit.wikimedia.org/r/q/I8fe383b8e4bc69bbd3feccef442b19c202423763

## [CVE-2026-151280](https://tracker.security.nixos.org/suggestions/by-id/95118) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151280))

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

**Diff message reveals hidden author of a revision if the next revision of the page was created by the same user**
Exposure of Sensitive Information to an Unauthorized Actor vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files includes/Diff/DifferenceEngine.php, includes/diff/DifferenceEngine.php. This issue affects MediaWiki: from 1.43.0 before 1.43.14, from 1.45.0 before 1.45.9, from 1.46.0 before 1.46.5, from 1.47.0 before 1.47.1.

### References

- https://phabricator.wikimedia.org/T442797
- https://gerrit.wikimedia.org/r/q/Ifa3edb177175b3cc8b1f4959a219e30a50764244

## [CVE-2026-151291](https://tracker.security.nixos.org/suggestions/by-id/95143) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151291))

**8.5 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**CentralAuth (Core Patch): Account takeover via unvalidated wiki ID in central autologin redirect**
URL Redirection to Untrusted Site ('Open Redirect') vulnerability in Wikimedia Foundation MediaWiki, MediaWiki - CampaignEvents Extension, MediaWiki - CentralAuth Extension, MediaWiki - CheckUser Extension, MediaWiki - EventBus Extension, MediaWiki - GlobalUserPage Extension, MediaWiki - OAuth Extension, MediaWiki - ReadingLists Extension, MediaWiki - SiteMatrix Extension. This vulnerability is associated with program files includes/Config/SiteConfiguration.php, includes/SpecialSiteMatrix.php, includes/config/SiteConfiguration.php. This issue affects MediaWiki, MediaWiki - CampaignEvents Extension, MediaWiki - CentralAuth Extension, MediaWiki - CheckUser Extension, MediaWiki - EventBus Extension, MediaWiki - GlobalUserPage Extension, MediaWiki - OAuth Extension, MediaWiki - ReadingLists Extension, MediaWiki - SiteMatrix Extension: 1.43, 1.45, 1.46, 1.47.

### References

- https://phabricator.wikimedia.org/T445510
- https://gerrit.wikimedia.org/r/q/I31d1db2f9165650d0a5c6f87e7fe1fc6d4602879
- https://gerrit.wikimedia.org/r/q/I9ed65b055435b004392cceb53c0e8c38e866487b
- https://gerrit.wikimedia.org/r/q/Ia258b585b4271668dcc732d257fbe526410831cd
- https://gerrit.wikimedia.org/r/q/Ia6464b21f46754e8f56c4342c72d4dc51d6c0201
- https://gerrit.wikimedia.org/r/q/Ic99b7d474980719fd6f47af3abac5400b26052e4
- https://gerrit.wikimedia.org/r/q/Icff82425055804e8063b79da7458a47c13cd5d67
- https://gerrit.wikimedia.org/r/q/Id2308f40e3d8c6c8ae859d986750b850ce13e313
- https://gerrit.wikimedia.org/r/q/Id47bb48993faf21e3ad34759b1929a70b7d0d278
- https://gerrit.wikimedia.org/r/q/If5c5d26c081141b24e6d2603dbeb8c475aaa9a70
- https://gerrit.wikimedia.org/r/q/If8a2c0444b9e12c4161715c22701f54c16e7c630

## [CVE-2026-151292](https://tracker.security.nixos.org/suggestions/by-id/95286) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151292))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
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
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Action API: Private wiki page disclosure via request URL parsed as wikitext**
Improper Neutralization of Special Elements in Output Used by a Downstream Component ('Injection') vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files includes/Api/ApiFormatBase.php, includes/api/ApiFormatBase.php. This issue affects MediaWiki: from 1.43.0 before 1.43.14, from 1.45.0 before 1.45.9, from 1.46.0 before 1.46.5, from 1.47.0 before 1.47.1.

### References

- https://phabricator.wikimedia.org/T445533
- https://gerrit.wikimedia.org/r/q/Ic5293125b5a809dba27b8033e65099a38dee5507

## [CVE-2026-151278](https://tracker.security.nixos.org/suggestions/by-id/95593) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151278))

**5.1 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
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
- Modified User Interaction (MUI): Active (A)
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

**Special:MyTalk: action=raw lets other websites identify logged-in users**
Exposure of Sensitive Information to an Unauthorized Actor vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files includes/Actions/RawAction.php, includes/Specials/Redirects/SpecialMypage.php, includes/Specials/Redirects/SpecialMytalk.php, includes/Specials/SpecialMyLanguage.php, includes/actions/RawAction.php, includes/specials/SpecialMyLanguage.php, includes/specials/redirects/SpecialMypage.php, includes/specials/redirects/SpecialMytalk.php, languages/i18n/en.json, languages/i18n/qqq.json. This issue affects MediaWiki: from 1.43.0 before 1.43.14, from 1.45.0 before 1.45.9, from 1.46.0 before 1.46.5, from 1.47.0 before 1.47.1.

### References

- https://phabricator.wikimedia.org/T442575
- https://gerrit.wikimedia.org/r/q/Ib6d49cd5fe5a801aa93eb9c84f2bf1619f5a9b03
- https://gerrit.wikimedia.org/r/q/Ic804c06feac8650f939369f8aebd1cf0789b076b
- https://gerrit.wikimedia.org/r/q/Id352943698ec67030098d2c62060a052bb62dde1

## [CVE-2026-151294](https://tracker.security.nixos.org/suggestions/by-id/95636) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151294))

**6.8 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:A/VC:N/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**MediaWiki core: Privilege escalation via grants not limiting group-assignment config**
Improper Access Control vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files RELEASE-NOTES-1.48, docs/config-schema.yaml, includes/MainConfigSchema.php, includes/Permissions/PermissionManager.php, includes/User/UserGroupManager.php, includes/config-schema.php, includes/user/UserGroupManager.php, languages/i18n/en.json, languages/i18n/qqq.json, languages/i18n/userrights/en.json, languages/i18n/userrights/qqq.json. This issue affects MediaWiki: from 1.43.0 before 1.43.14, from 1.45.0 before 1.45.9, from 1.46.0 before 1.46.5, from 1.47.0 before 1.47.1.

### References

- https://phabricator.wikimedia.org/T445812
- https://gerrit.wikimedia.org/r/q/I7d6cec44cf36a55236d73b14389eb6f9d12fa959

## [CVE-2026-151261](https://tracker.security.nixos.org/suggestions/by-id/95859) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151261))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Revert metadata (mw-undo tag) can be forged on arbitrary edits via wpUndidRevision**
Vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files includes/Storage/EditResultBuilder.php. This issue affects MediaWiki: from 1.43.0 before 1.43.14, from 1.45.0 before 1.45.9, from 1.46.0 before 1.46.5, from 1.47.0 before 1.47.1.

### References

- https://phabricator.wikimedia.org/T436399
- https://gerrit.wikimedia.org/r/q/I28980f7bc8ed1b4a0b5c18410e26507a4a883b33

## [CVE-2026-151259](https://tracker.security.nixos.org/suggestions/by-id/95910) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151259))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Ordinary uploaders can replace media on cascade-protected pages through File redirects**
Vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files includes/EditPage/Constraint/ImageRedirectConstraint.php, includes/editpage/Constraint/ImageRedirectConstraint.php. This issue affects MediaWiki: from 1.43.0 before 1.43.14, from 1.45.0 before 1.45.9, from 1.46.0 before 1.46.5, from 1.47.0 before 1.47.1.

### References

- https://phabricator.wikimedia.org/T435212
- https://gerrit.wikimedia.org/r/q/I9bfeb3710dd5f25f41515b7eb13b5edc2572b311

## [CVE-2026-151296](https://tracker.security.nixos.org/suggestions/by-id/95743) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151296))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:N/PR:N/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Password reset links not invalidated upon changing email**
Vulnerability in Wikimedia Foundation MediaWiki. This issue affects MediaWiki: from 1.43.0 before 1.43.14, from 1.45.0 before 1.45.9, from 1.46.0 before 1.46.5, from 1.47.0 before 1.47.1.

### References

- https://phabricator.wikimedia.org/T192727

## [CVE-2026-151274](https://tracker.security.nixos.org/suggestions/by-id/95093) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151274))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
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
- Exploit Maturity (E): Not Defined (X)

**MediaWiki-Action-API: deeply nested {{ in action=parse/expandtemplates prop=parsetree crashes the PHP worker**
Uncontrolled Resource Consumption vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files includes/Parser/Preprocessor.php, includes/Parser/Preprocessor_Hash.php, includes/parser/Preprocessor.php, includes/parser/Preprocessor_Hash.php. This issue affects MediaWiki: from 1.43.0 before 1.43.14, from 1.45.0 before 1.45.9, from 1.46.0 before 1.46.5, from 1.47.0 before 1.47.1.

### References

- https://phabricator.wikimedia.org/T441034
- https://gerrit.wikimedia.org/r/q/I8ac6345b1877367f90934315e6d5745758df9e28

## [CVE-2026-151277](https://tracker.security.nixos.org/suggestions/by-id/95845) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151277))

**5.1 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): High (H)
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
- Modified Privileges Required (MPR): High (H)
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

**Special:Block: Opening via block ID shows the target of a hidden block to users without hideuser**
Exposure of Sensitive Information to an Unauthorized Actor vulnerability in Wikimedia Foundation MediaWiki. This vulnerability is associated with program files includes/Specials/SpecialBlock.php, includes/specials/SpecialBlock.php. This issue affects MediaWiki: from 1.43.0 before 1.43.14, from 1.45.0 before 1.45.9, from 1.46.0 before 1.46.5, from 1.47.0 before 1.47.1.

### References

- https://phabricator.wikimedia.org/T442527
- https://gerrit.wikimedia.org/r/q/I2026b504ed62ba74289e4072df1e1cd5718037f5

## Affected packages

- `mediawiki` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mediawiki+in%3Atitle))
  - 1.46.3@master
  - 1.45.7@release-26.05
  - 1.46.3@release-26.11

## Affected package maintainers

@SuperSandro2000

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603614
