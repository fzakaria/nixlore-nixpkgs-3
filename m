From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Distribution_before_3.1.5_sends_headers_such_as_Authorization_t?= =?utf-8?q?o_cross-origin_=E2=80=A6?=
Date: Wed, 23 Dec 2026 14:44:23 +0000
Message-ID: <606458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606458
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4109)

## [CVE-2026-156266](https://tracker.security.nixos.org/suggestions/by-id/97841) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156266))

**6.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:C/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Distribution before 3.1.5 sends headers such as Authorization to cross-origin …**
Distribution before 3.1.5 sends headers such as Authorization to cross-origin redirect targets. This occurs in notifications/http.go.

### References

- https://fetch.spec.whatwg.org/#http-redirect-fetch
- https://github.com/distribution/distribution/security/advisories/GHSA-6cx5-23wg-g9j9
- https://github.com/distribution/distribution/commit/ce74aa910178cfd25cb2573392d4a8edc0f3f451

## Affected packages

- `distribution` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+distribution+in%3Atitle))
  - 3.1.4@master
  - 3.1.1@release-26.05
  - 3.1.2@release-26.11

## Affected package maintainers

@katexochen

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606458
