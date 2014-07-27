From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zed: build from source and ditch the installer
Date: Sun, 27 Jul 2014 09:49:40 +0000
Message-ID: <3386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3386
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not like the previous commit I made - the zed installer.

Changes:
- build from scratch
- have executables in nix store (auto updater will not work, but probably it would not anyway because of needed patchelf)

If you installed zed from previous commit (zed-installer) then just remove `~/.zed` folder and `~/bin/zed`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3386
base-commit: 4895ace12757d277f3f2c80289915ddff9bc9697
