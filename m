From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libbitcoin: 2.11.0 -> 3.4.0
Date: Wed, 20 Dec 2017 18:59:54 +0000
Message-ID: <32904.rc158107676@nixpkgs.nixlore.dev>
In-Reply-To: <32904.patch.5b5e98b1599a@nixpkgs.nixlore.dev>
References: <32904@nixpkgs.nixlore.dev> <32904.patch.5b5e98b1599a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32904#discussion_r158107676
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/libbitcoin/libbitcoin.nix b/pkgs/tools/misc/libbitcoin/libbitcoin.nix
> @@ -34,8 +34,6 @@ in stdenv.mkDerivation {
>      platforms = platforms.linux ++ platforms.darwin;
>      maintainers = with maintainers; [ chris-martin ];
>  
> -    # https://wiki.unsystem.net/en/index.php/Libbitcoin/License
> -    # AGPL with an additional clause
>      license = licenses.agpl3;

The link is obsolete but the comment is not: the project claims to be licensed under "AGPL with a lesser clause" (where "lesser clause" must be the additional clause of LGPL: https://en.wikipedia.org/wiki/GNU_Lesser_General_Public_License#Differences_from_the_GPL)
