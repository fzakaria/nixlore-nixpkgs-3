From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ingen: svn 5675 -> unstable 2016-10-29
Date: Wed, 02 Nov 2016 12:29:40 +0000
Message-ID: <20039.rc86129941@nixpkgs.nixlore.dev>
In-Reply-To: <20039.patch.16c54ff20868@nixpkgs.nixlore.dev>
References: <20039@nixpkgs.nixlore.dev> <20039.patch.16c54ff20868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20039#discussion_r86129941
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ingen/default.nix b/pkgs/applications/audio/ingen/default.nix
> @@ -1,21 +1,21 @@
> [...]
> +, lv2-git, makeWrapper, pkgconfig, python, raul, rdflib, serd, sord, sratom
>  , suil
>  }:
>  
>  stdenv.mkDerivation  rec {
> -  name = "ingen-svn-${rev}";
> -  rev = "5675";
> +  name = "ingen-git-${rev}";

git -> unstable
