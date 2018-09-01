From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 10:53:14 +0000
Message-ID: <45890.rc214510608@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r214510608
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13515,20 +13508,20 @@ in {
> [...]
> -
>      buildInputs = with self; [ nose ];
>  
>      meta = {
> -      homepage = http://pythonpaste.org/tempita/;
> +      homepage = https://github.com/gjhiggins/tempita;
>        description = "A very small text templating language";
>      };

Please move this out of `python-packages.nix`.
