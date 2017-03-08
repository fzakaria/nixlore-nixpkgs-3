From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: use GHCJS to build Setup.hs for GHCJS packages
Date: Wed, 08 Mar 2017 08:27:28 +0000
Message-ID: <23614.rc104866150@nixpkgs.nixlore.dev>
In-Reply-To: <23614.patch.b22690d8eccf@nixpkgs.nixlore.dev>
References: <23614@nixpkgs.nixlore.dev> <23614.patch.b22690d8eccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23614#discussion_r104866150
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -131,10 +131,11 @@ let
>      "--configure-option=--host=${ghc.cross.config}"
>    ] ++ crossCabalFlags);
>  
> -  setupCompileFlags = [

Ditto.
