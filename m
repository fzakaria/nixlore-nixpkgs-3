From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librepcb-unstable: 2017-12-29 -> 2018-06-28
Date: Fri, 29 Jun 2018 22:43:00 +0000
Message-ID: <42786.rc199296443@nixpkgs.nixlore.dev>
In-Reply-To: <42786.patch.7aa94c92f67c@nixpkgs.nixlore.dev>
References: <42786@nixpkgs.nixlore.dev> <42786.patch.7aa94c92f67c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42786#discussion_r199296443
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20569,7 +20569,7 @@ with pkgs;
>      boost = boost160;
>    };
>  
> -  librepcb = libsForQt5.callPackage ../applications/science/electronics/librepcb { };
> +  librepcb = libsForQt59.callPackage ../applications/science/electronics/librepcb { };

Why is it necessary to use the older qt 5.9 instead of the current default 5.11 ?
