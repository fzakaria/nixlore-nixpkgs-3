From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librepcb-unstable: 2017-12-29 -> 2018-06-28
Date: Sat, 30 Jun 2018 05:52:37 +0000
Message-ID: <42786.rc199313962@nixpkgs.nixlore.dev>
In-Reply-To: <42786.rc199296443@nixpkgs.nixlore.dev>
References: <42786@nixpkgs.nixlore.dev> <42786.rc199296443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42786#discussion_r199313962
X-GitHub-Login: Luz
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

Thanks for the input!
I just tried 5.11 and it works too.
