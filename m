From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] claws-mail: fix issues with hicolor-icon-theme and shared-mime-info
Date: Wed, 30 Sep 2015 16:58:53 +0000
Message-ID: <10157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10157
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Claws is installing a `~/.nix-profile/share/icons/hicolor/icon-theme.cache`, which conflicts with other packages doing so, and which hicolor-icon-theme hooks should remove.
- Fixes Claws's inability to be installed in a user environment with shared-mime-info (#10156).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10157
base-commit: c0a83cbc4977c725ce61e8a8172b66fe4e2e8396
