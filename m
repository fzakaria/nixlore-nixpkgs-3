From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Feature/brother ql
Date: Thu, 09 Aug 2018 09:23:06 +0000
Message-ID: <44646.rc208861695@nixpkgs.nixlore.dev>
In-Reply-To: <44646.patch.87b8a1a48a56@nixpkgs.nixlore.dev>
References: <44646@nixpkgs.nixlore.dev> <44646.patch.87b8a1a48a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44646#discussion_r208861695
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brother_ql/default.nix b/pkgs/development/python-modules/brother_ql/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ future packbits pillow pyusb ];
> +
> +  meta = with stdenv.lib; {
> +    description = ''Python package for the raster language protocol of the Brother QL series\
> +                   label printers (QL-500, QL-550, QL-570, QL-700, QL-710W, QL-720NW, QL-800,\
> +                   QL-820NWB, QL-1050 and more)'';

This *must* be a short one-liner: https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
