From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development/libraries: add missing descriptions and homepages
Date: Tue, 12 Nov 2019 23:57:03 +0000
Message-ID: <73312.rc345508712@nixpkgs.nixlore.dev>
In-Reply-To: <73312.patch.88490a52d812@nixpkgs.nixlore.dev>
References: <73312@nixpkgs.nixlore.dev> <73312.patch.88490a52d812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73312#discussion_r345508712
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ilmbase/default.nix b/pkgs/development/libraries/ilmbase/default.nix
> @@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
>    doCheck = stdenv.isx86_64;
>  
>    meta = with stdenv.lib; {
> +    description = "A basic, light-weight, and efficient representation of 2D and 3D vectors and matrices and other mathematical objects, functions, and data types common in computer graphics applications.";

Probably too long.
Other distros' desc: https://repology.org/project/ilmbase/information
