From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development/libraries: add missing descriptions and homepages
Date: Sat, 16 Nov 2019 00:28:48 +0000
Message-ID: <73312.rc347061122@nixpkgs.nixlore.dev>
In-Reply-To: <73312.rc345508712@nixpkgs.nixlore.dev>
References: <73312@nixpkgs.nixlore.dev> <73312.rc345508712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73312#discussion_r347061122
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ilmbase/default.nix b/pkgs/development/libraries/ilmbase/default.nix
> @@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
>    doCheck = stdenv.isx86_64;
>  
>    meta = with stdenv.lib; {
> +    description = "A basic, light-weight, and efficient representation of 2D and 3D vectors and matrices and other mathematical objects, functions, and data types common in computer graphics applications.";

fixed
