From: "urkud" <urkud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gnupg: fix pinentry in sway (fix a typo in 3c39093c0d1)
Date: Wed, 30 Oct 2019 06:05:35 +0000
Message-ID: <72283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72283
X-GitHub-Login: urkud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix a typo in 3c39093c0d1: should be `config`, not `cfg`.

###### Things done

- [X] Tested on NixOS with `config.programs.sway.enable = true` and `config.services.xserver.enable = false`; it evaluates and builds now.
###### Notify maintainers

cc @globin - the author of 3c39093c0d1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72283
base-commit: f6d41b4b1d1ffae5fbfd24853e3a9b331b95d9bd
