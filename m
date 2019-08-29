From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falkon: use qt5's mkDerivation
Date: Thu, 29 Aug 2019 08:36:30 +0000
Message-ID: <67669.rc318949171@nixpkgs.nixlore.dev>
In-Reply-To: <67669.patch.a39b76308017@nixpkgs.nixlore.dev>
References: <67669@nixpkgs.nixlore.dev> <67669.patch.a39b76308017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67669#discussion_r318949171
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/falkon/default.nix b/pkgs/applications/networking/browsers/falkon/default.nix
> @@ -1,11 +1,12 @@
> [...]
>  , qtsvg, qttools, qtwebengine, qtx11extras
>  , qtwayland
>  , kwallet
>  }:
>  
> -stdenv.mkDerivation rec {
> +mkDerivation rec {
>    name = "falkon-${version}";

name -> pname?
