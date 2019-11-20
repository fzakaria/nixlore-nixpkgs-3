From: "ivanovsaleksejs" <ivanovsaleksejs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: source-sans-pro font is broken after version upgrade
Date: Wed, 20 Nov 2019 19:35:48 +0000
Message-ID: <73830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73830
X-GitHub-Login: ivanovsaleksejs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Probably caused by  [07753d8](https://github.com/NixOS/nixpkgs/commit/3d8e8cb2baf5857402ee08b71a19f542c261b002). When printing, some of the characters are broken (replaced by ☒ symbol). Also, all regular characters are replaced by italic. Bold characters are not affected. Characters look good in editors or PDF viewers - they are broken only when printed out. Tested the older version of this font - it works properly.

**To Reproduce**
1. Install source-sans-pro font.
2. Print a document that contains text with this font.

**Expected behavior**
Fonts should work properly.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84, NixOS, 19.09.1292.e1843646b04 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1292.e1843646b04"`
 - channels(aleksejs): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73830
