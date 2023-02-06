From: "raehik" <raehik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OSX: fixDarwinDylibNames should be part of stdenv builder
Date: Mon, 06 Feb 2023 14:03:10 +0000
Message-ID: <21624.c1419130569@nixpkgs.nixlore.dev>
In-Reply-To: <21624@nixpkgs.nixlore.dev>
References: <21624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21624#issuecomment-1419130569
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I ran across this trying to use [keystone](https://github.com/NixOS/nixpkgs/blob/6465e9428e678d178365a3ff2bc88556ad281083/pkgs/development/libraries/keystone/default.nix) with a fairly confusing error (the great Haskell Nix folks helped out). [(Hydra build log)](https://hydra.nixos.org/build/207555617/nixlog/2)
