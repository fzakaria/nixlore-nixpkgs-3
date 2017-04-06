From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No validation for environment.gnome3.excludePackages
Date: Thu, 06 Apr 2017 07:51:09 +0000
Message-ID: <24667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24667
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `excludePackages` option will silently ignore any packages that aren't optional packages for GNOME. This could be confusing. The same applies for the corresponding lxqt option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24667
