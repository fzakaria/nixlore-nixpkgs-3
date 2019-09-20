From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [WIP] djvulibre: adopt
Date: Fri, 20 Sep 2019 02:59:53 +0000
Message-ID: <69046.rc326455330@nixpkgs.nixlore.dev>
In-Reply-To: <69046.r290934119@nixpkgs.nixlore.dev>
References: <69046@nixpkgs.nixlore.dev> <69046.r290934119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69046#discussion_r326455330
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/djvulibre/default.nix b/pkgs/applications/misc/djvulibre/default.nix
> @@ -13,10 +13,10 @@ stdenv.mkDerivation rec {
>    buildInputs = [ libjpeg libtiff librsvg libiconv ];
>  
>    meta = with stdenv.lib; {
> -    description = "A library and viewer for the DJVU file format for scanned images";
> +    description = "The big set of CLI tools to make/modify/optimize/show/export DJVU files";

Nitpick - I don't know if this is really "The big set" but it's definitely "A set".
