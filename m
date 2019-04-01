From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: 2019.0.117 -> 2019.3.199
Date: Mon, 01 Apr 2019 19:03:51 +0000
Message-ID: <58689.rc271008395@nixpkgs.nixlore.dev>
In-Reply-To: <58689.rc271000655@nixpkgs.nixlore.dev>
References: <58689@nixpkgs.nixlore.dev> <58689.rc271000655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58689#discussion_r271008395
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -60,8 +60,8 @@ stdenvNoCC.mkDerivation rec {
>    outputHashAlgo = "sha256";
>    outputHashMode = "recursive";
>    outputHash = if stdenvNoCC.isDarwin
> -    then "00d49ls9vcjan1ngq2wx2q4p6lnm05zwh67hsmj7bnq43ykrfibw"
> -    else "1amagcaan0hk3x9v7gg03gkw02n066v4kmjb32yyzsy5rfrivb1a";
> +    then "00d49ls9vcjan1ngq2wx2q4p6lnm05zwh67hsmj7bnq44ykrfibw"

```suggestion
    then "0rwm46v9amq2clm6wxhr98zzbafr485dz05pihlqsbrbabmlfw30"
```
