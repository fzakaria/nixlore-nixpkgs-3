From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WordPress Converter for Media plugin < 6.7.6 - Cross Site Scripting (XSS) vulnerability
Date: Sat, 02 Jan 2027 13:49:04 +0000
Message-ID: <610604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610604
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0047)

## [CVE-2026-159878](https://tracker.security.nixos.org/suggestions/by-id/103988) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-159878))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:L/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**WordPress Converter for Media plugin < 6.7.6 - Cross Site Scripting (XSS) vulnerability**
Improper Neutralization of Input During Web Page Generation ('Cross-site Scripting') vulnerability in Matt plugins Converter for Media webp-converter-for-media allows Stored XSS.This issue affects Converter for Media: from n/a before 6.7.6.

### References

- https://patchstack.com/database/wordpress/plugin/webp-converter-for-media/vulnerability/wordpress-converter-for-media-plugin-6-7-6-cross-site-scripting-xss-vulnerability?_s_id=cve (`vdb-entry`)

## Affected packages

- `wordpressPackages.plugins.webp-converter-for-media` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wordpressPackages.plugins.webp-converter-for-media+in%3Atitle))
  - 6.6.5@master
  - 6.6.5@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610604
