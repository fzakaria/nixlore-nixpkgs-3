From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: init easywatch and staticjinja
Date: Fri, 21 Dec 2018 18:42:58 +0000
Message-ID: <52637.rc243661120@nixpkgs.nixlore.dev>
In-Reply-To: <52637.patch.7f950224a6a2@nixpkgs.nixlore.dev>
References: <52637@nixpkgs.nixlore.dev> <52637.patch.7f950224a6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52637#discussion_r243661120
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5111,6 +5111,10 @@ in {
>  
>    importlib-resources = callPackage ../development/python-modules/importlib-resources {};
>  
> +  easywatch = callPackage ../development/python-modules/easywatch { };

These should sorta be alphabetically sorted throughout.
