From: "AveryLychee" <AveryLychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Auto Upgrade: Added a 'dates' option, so the time of the update can be set
Date: Fri, 18 Dec 2015 08:20:29 +0000
Message-ID: <11804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11804
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, it uses the same time as the previous version, so any existing configs won't be accepted.

I've only tested this on my own system, so if more tests are required, please let me know.

(Most of the code has been copied from [nix-gc.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/nix-gc.nix)).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11804
base-commit: eab677ea213e040e6102f4acf7fb8ec59b1bb5d4
