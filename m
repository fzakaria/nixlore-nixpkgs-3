From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WordPress Antispam Bee plugin < 2.12.0 - Cross Site Scripting (XSS) vulnerability
Date: Thu, 17 Dec 2026 12:36:27 +0000
Message-ID: <603715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603715
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4040)

## [CVE-2026-148768](https://tracker.security.nixos.org/suggestions/by-id/94110) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-148768))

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

**WordPress Antispam Bee plugin < 2.12.0 - Cross Site Scripting (XSS) vulnerability**
Improper Neutralization of Input During Web Page Generation ('Cross-site Scripting') vulnerability in Pluginkollektiv Antispam Bee antispam-bee allows Stored XSS.This issue affects Antispam Bee: from n/a before 2.12.0.

### References

- https://patchstack.com/database/wordpress/plugin/antispam-bee/vulnerability/wordpress-antispam-bee-plugin-2-12-0-cross-site-scripting-xss-vulnerability?_s_id=cve (`vdb-entry`)

## Affected packages

- `wordpressPackages.plugins.antispam-bee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wordpressPackages.plugins.antispam-bee+in%3Atitle))
  - 2.11.13@master
  - 2.11.13@release-26.05
  - 2.11.13@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603715
