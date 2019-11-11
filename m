From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.CacheKyotoTycoon: init at 0.16
Date: Mon, 11 Nov 2019 11:01:17 +0000
Message-ID: <73204.rc344659144@nixpkgs.nixlore.dev>
In-Reply-To: <73204.patch.eb523b823cd4@nixpkgs.nixlore.dev>
References: <73204@nixpkgs.nixlore.dev> <73204.patch.eb523b823cd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73204#discussion_r344659144
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1175,6 +1175,21 @@ let
>      };
>    };
>  
> +  CacheKyotoTycoon = buildPerlModule {
> +    pname = "Cache-KyotoTycoon";
> +    version = "0.16";
> +    src = fetchurl {
> +      url = mirror://cpan/authors/id/T/TO/TOKUHIROM/Cache-KyotoTycoon-0.16.tar.gz;

Please quote the URL. https://github.com/NixOS/rfcs/pull/45
