From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spacy: 2.0.16 -> 2.0.18
Date: Sat, 15 Dec 2018 09:17:39 +0000
Message-ID: <52187.rc241943516@nixpkgs.nixlore.dev>
In-Reply-To: <52187.patch.d1edf245e8c1@nixpkgs.nixlore.dev>
References: <52187@nixpkgs.nixlore.dev> <52187.patch.d1edf245e8c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52187#discussion_r241943516
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
> @@ -66,7 +66,8 @@ buildPythonPackage rec {
>      substituteInPlace setup.py \
>        --replace "pathlib==1.0.1" "pathlib>=1.0.0,<2.0.0" \
>        --replace "plac>=0.9.6,<1.0.0" "plac>=0.9.6" \
> -      --replace "wheel>=0.32.0,<0.33.0" "wheel>=0.31.0"
> +      --replace "wheel>=0.32.0,<0.33.0" "wheel>=0.31.0" \

This line can be removed.
