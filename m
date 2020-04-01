From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.19.0.1 -> 0.19.1
Date: Wed, 01 Apr 2020 22:23:56 +0000
Message-ID: <83817.rc401945328@nixpkgs.nixlore.dev>
In-Reply-To: <83817.patch.e616142a2c05@nixpkgs.nixlore.dev>
References: <83817@nixpkgs.nixlore.dev> <83817.patch.e616142a2c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83817#discussion_r401945328
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -26,7 +26,7 @@ in stdenv.mkDerivation rec {
>      urls = [ "https://bitcoincore.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>               "https://bitcoin.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>             ];
> -    sha256 = "7ac9f972249a0a16ed01352ca2a199a5448fe87a4ea74923404a40b4086de284";
> +    sha256 = "1h3w7brc18145np920vy7j5ms5hym59hvr40swdjx34fbdaisngj";

Can you replace this with the hex version of the sha256 value?  This makes it easier to compare against the digitally signed value made by the maintainers.

Thanks.
