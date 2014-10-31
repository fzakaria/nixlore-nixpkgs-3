From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GhcMod not working with haskell-ghc-mod-ghc7.8.3-5.1.1.0-shared
Date: Fri, 31 Oct 2014 11:48:22 +0000
Message-ID: <4749.c61249641@nixpkgs.nixlore.dev>
In-Reply-To: <4749@nixpkgs.nixlore.dev>
References: <4749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4749#issuecomment-61249641
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh thanks. Sorry about that.

It is working nicely with the same version of ghc-mod on Arch linux ( `ghc-mod 5.1.1.0`) so I have assumed it was related to nix.

Here is the link to the related ghcMod issue:
https://github.com/kazu-yamamoto/ghc-mod/issues/391

I will have to wait for `ghc-mod v5.2.0.0` to be available on nixpkgs then.
