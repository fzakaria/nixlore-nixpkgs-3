From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] evilwm: implement NixOS WM module
Date: Mon, 20 Nov 2017 06:52:22 +0000
Message-ID: <31850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31850
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Allow enabling evilwm through `configuration.nix`.  Set `services.window-manager.evilwm.enable = true` to use evilwm.

Tested on NixOS 17.09.2075.ac35504065

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31850
base-commit: 905b7a6e73db9e272057e1f415c5260b0b1a33bb
