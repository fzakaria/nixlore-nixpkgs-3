From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init ldc at 1.3.0, fix bootstrap dmd build, fix dtools test, run dmd-testsuite in checkPhase and fix Foundation framework
Date: Mon, 28 Aug 2017 15:06:10 +0000
Message-ID: <28635.rc135548517@nixpkgs.nixlore.dev>
In-Reply-To: <28635.rc135505056@nixpkgs.nixlore.dev>
References: <28635@nixpkgs.nixlore.dev> <28635.rc135505056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28635#discussion_r135548517
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    make install
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "The LLVM-based D compiler";
> +    homepage = https://github.com/ldc-developers/ldc;
> +    # from https://github.com/ldc-developers/ldc/blob/master/LICENSE
> +    license = with licenses; [ bsd3 boost mit ncsa gpl2Plus ];

Sounds nice.
I added myself to the maintainers. Thanks.
