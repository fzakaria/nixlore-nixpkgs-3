From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thunar: improvements
Date: Sat, 10 Oct 2015 16:30:26 +0000
Message-ID: <10306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10306
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the possibility to specify plugin set to
be used as overridable `thunar` derivation argument.

New nixos config attribute:
`services.xserver.desktopManager.xfce.thunarPlugins`
that allows user to specify plugins in the context
of nixos.

Tests:
-  With and without plugins.
-  Using the nixos attributes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10306
base-commit: 70bb55536898a20d81fa2a10ef9ac80e42d417ac
