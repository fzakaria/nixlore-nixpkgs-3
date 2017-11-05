From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: R38 -> R39
Date: Sun, 05 Nov 2017 20:23:10 +0000
Message-ID: <31289.rc148969497@nixpkgs.nixlore.dev>
In-Reply-To: <31289.rc148967825@nixpkgs.nixlore.dev>
References: <31289@nixpkgs.nixlore.dev> <31289.rc148967825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31289#discussion_r148969497
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
> @@ -11,18 +12,18 @@ with stdenv.lib;
> [...]
> -    sha256 = "0nabl6949s7awy7rnr4ck52v50xr0hwr280fyzsqixgp8w369jn0";
> +    sha256 = "0cw7w8xiwhxhwykydy13m44wm9vn9hrsi30z6017ngga9d84fhqy";
>    };
>  
>    nativeBuildInputs = [ pkgconfig autoreconfHook ];
>    buildInputs = [
> -    zimg libass tesseract yasm
> +    zimg libass tesseract yasm nasm

Thanks. No, apparently they switched to nasm and I forgot to remove yasm.
