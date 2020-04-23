From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] reason-language-server: init at 1.7.8
Date: Thu, 23 Apr 2020 13:48:14 +0000
Message-ID: <85841.rc413809828@nixpkgs.nixlore.dev>
In-Reply-To: <85841.patch.43fa9e84aea9@nixpkgs.nixlore.dev>
References: <85841@nixpkgs.nixlore.dev> <85841.patch.43fa9e84aea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85841#discussion_r413809828
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/build-bs-platform.nix b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
> @@ -57,8 +57,7 @@ stdenv.mkDerivation rec {
>      cp jscomp/others/*.ml jscomp/others/*.mli jscomp/others/*.cm* $out/lib/ocaml
>      cp jscomp/stdlib-406/*.ml jscomp/stdlib-406/*.mli jscomp/stdlib-406/*.cm* $out/lib/ocaml
>      cp bsconfig.json package.json $out
> -    ln -s $out/bsb $out/bin/bsb
> -    ln -s $out/bsc $out/bin/bsc
> -    ln -s $out/bsrefmt $out/bin/bsrefmt
> +    ln -s $out/bsb $out/bsc $out/bsrefmt $out/bin
> +    ln -s $out/bsb $out/bsc $out/bsrefmt $out/lib

can you explain this change? Thanks!
