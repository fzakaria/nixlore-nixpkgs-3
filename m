From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Mon, 01 Jun 2015 06:08:13 +0000
Message-ID: <7659.c107319344@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-107319344
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One nice thing about haskell-ng is you can repeatedly override the package set. Nixpkgs, on the other hand, defines a override function `applyGlobalOverrides` only temporary for integrating the config. Now I'm even more strongly in the camp that we should add a `overrideNg` that works exactly like haskell-ng, and deprecate `nixpkgs.pkgs`.
