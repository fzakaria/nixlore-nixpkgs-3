From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Feature/brother ql
Date: Tue, 07 Aug 2018 23:32:32 +0000
Message-ID: <44646.rc208416388@nixpkgs.nixlore.dev>
In-Reply-To: <44646.patch.87b8a1a48a56@nixpkgs.nixlore.dev>
References: <44646@nixpkgs.nixlore.dev> <44646.patch.87b8a1a48a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44646#discussion_r208416388
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brother_ql/default.nix b/pkgs/development/python-modules/brother_ql/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  propagatedBuildInputs = [ future packbits pillow pyusb ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Python package for the raster language protocol of the Brother QL series label printers (QL-500, QL-550, QL-570, QL-700, QL-710W, QL-720NW, QL-800, QL-820NWB, QL-1050 and more)";
> +    homepage = https://github.com/pklaus/brother_ql;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ];

Maintainer required.
