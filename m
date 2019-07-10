From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] proj: 5.2.0 -> 6.1.1
Date: Wed, 10 Jul 2019 07:01:34 +0000
Message-ID: <64551.rc301911762@nixpkgs.nixlore.dev>
In-Reply-To: <64551.patch.d55cba68ff39@nixpkgs.nixlore.dev>
References: <64551@nixpkgs.nixlore.dev> <64551.patch.d55cba68ff39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64551#discussion_r301911762
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -1,18 +1,25 @@
> [...]
>    doCheck = stdenv.is64bit;
>  
>    meta = with stdenv.lib; {
>      description = "Cartographic Projections Library";
> -    homepage = https://proj4.org;
> +    homepage = "https://proj4.org";
>      license = licenses.mit;
>      platforms = platforms.linux ++ platforms.darwin;

This can be dropped.
