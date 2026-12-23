From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Local Privilege Escalation via Incomplete Privilege Dropping in TeamViewer Clients for Linux
Date: Wed, 23 Dec 2026 14:49:37 +0000
Message-ID: <606500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606500
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4149)

## [CVE-2026-154959](https://tracker.security.nixos.org/suggestions/by-id/99743) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154959))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Local Privilege Escalation via Incomplete Privilege Dropping in TeamViewer Clients for Linux**
Improper privilege management in the TeamViewer Remote, Tensor, and ONE Full Client and Host for Linux prior to version 15.85.6 allows a local unprivileged attacker to escalate privileges to root via an attacker-controlled D-Bus session address due to incomplete privilege dropping in the teamviewerd service.

### References

- https://www.teamviewer.com/en/resources/trust-center/security-bulletins/tv-2026-1020/ (`vendor-advisory`)

## Affected packages

- `teamviewer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+teamviewer+in%3Atitle))
  - 15.84.8@master
  - 15.84.8@release-26.05
  - 15.84.8@release-26.11

## Affected package maintainers

@gador, @c4patino, @jraygauthier

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606500
