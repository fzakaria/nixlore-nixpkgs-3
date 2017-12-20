From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libbitcoin: 2.11.0 -> 3.4.0
Date: Wed, 20 Dec 2017 23:04:29 +0000
Message-ID: <32904.rc158159209@nixpkgs.nixlore.dev>
In-Reply-To: <32904.rc158107676@nixpkgs.nixlore.dev>
References: <32904@nixpkgs.nixlore.dev> <32904.rc158107676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32904#discussion_r158159209
X-GitHub-Login: asymmetric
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

I don't really understand. Is it AGPL or LGPL? What is the additional clause exactly?

I also couldn't find any difference between [their license](https://libbitcoin.org/files/license.txt) and the [AGPL](https://www.gnu.org/licenses/agpl-3.0.en.html), although admittedly I didn't look very hard.
