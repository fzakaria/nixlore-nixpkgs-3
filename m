From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Whole-system tests documentation seems outdated
Date: Sat, 26 Apr 2014 11:44:24 +0000
Message-ID: <2413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2413
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs say to run nix-build tests/ -A gnome3. However there's no default.nix. Perhaps it should be nix-build tests/gnome3.nix:
http://nixos.org/nixos/manual/#idm140687155798000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2413
