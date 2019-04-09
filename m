From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brackets: add missing dependencies.
Date: Tue, 09 Apr 2019 02:42:09 +0000
Message-ID: <59195.r224170215@nixpkgs.nixlore.dev>
In-Reply-To: <59195@nixpkgs.nixlore.dev>
References: <59195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59195#pullrequestreview-224170215
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and executes for me :+1: 

> I'm sorry that's my first contribution and despite NixOS being my daily driver I'm really not familiar with packaging process and builds.

If you wanted to test this change without nix-env, one could perform
```
nix-build -A brackets
./result/bin/brackets
```
With cwd being the checkout.

Though testing applications with nix-env is a good thing to do also.
(you can `nix-env -i` on the symlink too)

More info here:
* https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages
* https://nixos.org/nixpkgs/manual/#chap-submitting-changes
(maybe you've already read)

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
