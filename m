From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Wed, 28 Feb 2018 07:05:31 +0000
Message-ID: <36108.rc171157410@nixpkgs.nixlore.dev>
In-Reply-To: <36108.patch.33e16997b98d@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev> <36108.patch.33e16997b98d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#discussion_r171157410
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -629,16 +629,15 @@ in {
> [...]
> -    disabled = isPy3k;
> +    name = "async-0.6.2";
>      meta.maintainers = with maintainers; [ ];
>  
>      buildInputs = with self; [ pkgs.zlib ];
>      doCheck = false;
>  
>      src = pkgs.fetchurl {

`fetchPypi`
