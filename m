From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks: 3.0.4 -> 3.1.3
Date: Wed, 19 Jun 2019 19:01:23 +0000
Message-ID: <63523.c503688145@nixpkgs.nixlore.dev>
In-Reply-To: <63523@nixpkgs.nixlore.dev>
References: <63523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63523#issuecomment-503688145
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails for me non-nixos linux x86_64

```
building '/nix/store/a79j22ib4b1ynd5qn5f2vi4hfimid4k6-luarocks-nix-3.1.3.drv'...
unpacking sources
unpacking source archive /nix/store/bdia5298mxqqxgz7i0pv0z70821629gh-source
source root is source
patching sources
applying patch /nix/store/djx2aqx0rdwbp4kaw45ga8xgd9759dpj-darwin-3.0.x.patch
patching file src/luarocks/core/cfg.lua
Hunk #1 FAILED at 425.
Hunk #2 succeeded at 436 (offset 2 lines).
1 out of 2 hunks FAILED -- saving rejects to file src/luarocks/core/cfg.lua.rej
builder for '/nix/store/a79j22ib4b1ynd5qn5f2vi4hfimid4k6-luarocks-nix-3.1.3.drv' failed with exit code 1
```
