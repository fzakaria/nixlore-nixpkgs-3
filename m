From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vit 2.0.0
Date: Wed, 16 Oct 2019 16:21:19 +0000
Message-ID: <71197.rc335576982@nixpkgs.nixlore.dev>
In-Reply-To: <71197.patch.a104aad1a660@nixpkgs.nixlore.dev>
References: <71197@nixpkgs.nixlore.dev> <71197.patch.a104aad1a660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71197#discussion_r335576982
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5465,6 +5467,8 @@ in {
>  
>    virtualenvwrapper = callPackage ../development/python-modules/virtualenvwrapper { };
>  
> +  vit = callPackage ../development/python-modules/vit { };

is there documented use of it as a  python module?
