From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtkit: apply security relevant patch
Date: Wed, 05 Oct 2016 16:39:39 +0000
Message-ID: <19265.rc82016223@nixpkgs.nixlore.dev>
In-Reply-To: <19265.patch.c684eb756a01@nixpkgs.nixlore.dev>
References: <19265@nixpkgs.nixlore.dev> <19265.patch.c684eb756a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19265#discussion_r82016223
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtkit/default.nix b/pkgs/os-specific/linux/rtkit/default.nix
> @@ -13,10 +13,17 @@ stdenv.mkDerivation rec {
>    ];
>  
>    patches = [
> +    # Drop removed ControlGroup stanza
>      (fetchpatch {
> -      url = "https://anonscm.debian.org/cgit/pkg-multimedia/rtkit.git/plain/debian/patches/0002-Drop-Removed-ControlGroup-stanza.patch?id=21f2c6be6985c777cbf113c67043353406744050";
> +      url = "http://git.0pointer.net/rtkit.git/patch/?id=6c28e20c0be2f616a025059fda0ffac84e7f4f17";
>        sha256 = "0lsxk5nv08i1wjb4xh20i5fcwg3x0qq0k4f8bc0r9cczph2sv7ck";

hash changed to `0lsxk5nv08i1wjb4xh20i5fcwg3x0qq0k4f8bc0r9cczph2sv7ck`
