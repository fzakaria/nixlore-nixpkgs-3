From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't enable gitlab module
Date: Mon, 19 Oct 2015 10:08:29 +0000
Message-ID: <10476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10476
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, 

Whenever I try to enable the gitlab module, it fails to install with the error : `The unique option`services.postgresql.package' is defined multiple times, in `/nix/store/igd20r92j317ks59qqfr69bkb5sbralf-nixos-16.03pre70421.e57024f/nixos/nixpkgs/nixos/modules/services/misc/gitlab.nix' and`/nix/store/igd20r92j317ks59qqfr69bkb5sbralf-nixos-16.03pre70421.e57024f/nixos/nixpkgs/nixos/modules/services/databases/postgresql.nix'.`

The configuration.nix and full trace can be found at https://gist.github.com/roblabla/0acfd800aa1114a784e0 .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10476
