From: "nomosyn" <nomosyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpm: support on darwin
Date: Mon, 11 May 2015 12:49:30 +0000
Message-ID: <7808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7808
X-GitHub-Login: nomosyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Package ‘gpm-1.20.7’ in ‘/Users/nomos/Documents/tools/nixpkgs/pkgs/servers/gpm/default.nix:35’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.
For `nix-env` you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)


----


$ cd <path_to>/nixpkgs; git rev-parse HEAD
c206c9cd95811749ec8ee11905422d0ea046470d


----


$ sw_vers
ProductName:    Mac OS X
ProductVersion: 10.10.3
BuildVersion:   14D136

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7808
