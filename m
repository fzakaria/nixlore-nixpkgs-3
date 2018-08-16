From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splix: install color profiles and enable JBIG
Date: Thu, 16 Aug 2018 11:24:39 +0000
Message-ID: <45111.rc210560448@nixpkgs.nixlore.dev>
In-Reply-To: <45111.patch.d4f0848cae86@nixpkgs.nixlore.dev>
References: <45111@nixpkgs.nixlore.dev> <45111.patch.d4f0848cae86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45111#discussion_r210560448
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/splix/default.nix b/pkgs/misc/cups/drivers/splix/default.nix
> @@ -10,14 +30,23 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  buildInputs = [ cups zlib jbigkit ];
>  
>    meta = {
> -    homepage = http://splix.sourceforge.net;
> +    description = "CUPS drivers for SPL (Samsung Printer Language) printers";
> +    homepage = http://splix.ap2c.org;

Can you also add a license while you are at it?
