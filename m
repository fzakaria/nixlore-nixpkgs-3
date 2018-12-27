From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: init easywatch and staticjinja
Date: Thu, 27 Dec 2018 14:57:16 +0000
Message-ID: <52637.rc244168052@nixpkgs.nixlore.dev>
In-Reply-To: <52637.rc243661120@nixpkgs.nixlore.dev>
References: <52637@nixpkgs.nixlore.dev> <52637.rc243661120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52637#discussion_r244168052
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5111,6 +5111,10 @@ in {
>  
>    importlib-resources = callPackage ../development/python-modules/importlib-resources {};
>  
> +  easywatch = callPackage ../development/python-modules/easywatch { };

I'll try to find the correct place then

( This is probably the least sorted list in all nixpkgs :-P )
