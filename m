From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 13:10:34 +0000
Message-ID: <34761.rc167223053@nixpkgs.nixlore.dev>
In-Reply-To: <34761.patch.3c3bc83c392d@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.patch.3c3bc83c392d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167223053
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9786,11 +9796,11 @@ in {
> [...]
>    python_magic = buildPythonPackage rec {
> -    name = "python-magic-0.4.10";
> +    name = "python-magic-0.4.13";
>  
>      src = pkgs.fetchurl {
>        url = "mirror://pypi/p/python-magic/${name}.tar.gz";
> -      sha256 = "1hx2sjd4fdswswj3yydn2azxb59rjmi9b7jzh94lf1wnxijjizbr";
> +      sha256 = "128j9y30zih6cyjyjnxhghnvpjm8vw40a1q7pgmrp035yvkaqkk0";

Would you mind moving this to `development/python-modules/`, specifying `pname`, `version` and using `fetchPypi`?
