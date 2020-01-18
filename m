From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: 8.8.2-rc1 -> 8.8.2
Date: Sat, 18 Jan 2020 18:39:21 +0000
Message-ID: <77986.rc368241835@nixpkgs.nixlore.dev>
In-Reply-To: <77986.rc368241096@nixpkgs.nixlore.dev>
References: <77986@nixpkgs.nixlore.dev> <77986.rc368241096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77986#discussion_r368241835
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.8.2.nix b/pkgs/development/compilers/ghc/8.8.2.nix
> @@ -86,12 +86,12 @@ let
> [...]
> +  version = "8.8.2";
>    name = "${targetPrefix}ghc-${version}";
>  
>    src = fetchurl {
> -    url = "https://downloads.haskell.org/ghc/8.8.2-rc1/ghc-${version}-src.tar.xz";
> -    sha256 = "1gl4fzakjbhd94v1saxmr9sfzgk22m1b95jq51rxm93b2g4cixl4";
> +    url = "https://downloads.haskell.org/ghc/8.8.2/ghc-${version}-src.tar.xz";
> +    sha256 = "1qf4nrrxn0fnfvxri5m34nx6f3x2px85xhxnypapa4j3y3dh5xvj";

I was blindsided by https://github.com/NixOS/nix/issues/1880#issuecomment-366615204, but that is for GitHub downloads. Gotcha!
