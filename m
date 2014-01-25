From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.LWPUserAgentMockable: Disable tests
Date: Sat, 25 Jan 2014 11:57:08 +0000
Message-ID: <1591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1591
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests need network connectivity, which isn't available in a
chroot'ed environment (at least, it's not available on Hydra build machines).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1591
base-commit: 5dfd396f1865877335125a59aaa7a34fffc6749d
