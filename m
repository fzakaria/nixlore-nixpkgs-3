From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] terminfo: symlink terminfo to /etc for ncurses
Date: Tue, 27 Jun 2017 09:52:48 +0000
Message-ID: <26897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26897
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terminfo was bundled in the system path, but not made available via /etc/terminfo
This PR also collects all the scattered config in nixos/modules/config/terminfo.nix

This makes #19785 work for system-wide packages on NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26897
base-commit: d61c22341b00171b53697164cb8241184979d14c
