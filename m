From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5.1: fix broken source fetch
Date: Sat, 19 May 2018 15:12:27 +0000
Message-ID: <40748.c390411463@nixpkgs.nixlore.dev>
In-Reply-To: <40748@nixpkgs.nixlore.dev>
References: <40748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40748#issuecomment-390411463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40748&attempt_id=8ccdc66d-e281-4ebe-a6b5-2fd8e0b90cb9)

The following builds were skipped because they don't evaluate on x86_64-linux: lua5_1

Partial log (click to expand)
```
Cannot nix-instantiate `lua5_1' because:
error: while evaluating the attribute 'patches' of the derivation 'lua-5.1.5' at /var/lib/gc-of-borg/nix-root/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/gleber-bastion/pkgs/stdenv/generic/make-derivation.nix:148:11:
getting status of '/var/lib/gc-of-borg/nix-root/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/gleber-bastion/pkgs/development/interpreters/lua-5/5.1.0004-Fix-stack-overflow-in-vararg-functions.patch': No such file or directory

```
