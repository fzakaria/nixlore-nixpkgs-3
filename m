From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 16:24:31 +0000
Message-ID: <15043.rc89673875@nixpkgs.nixlore.dev>
In-Reply-To: <15043.r10216512@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.r10216512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89673875
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/debug.nix b/pkgs/stdenv/debug.nix
> @@ -0,0 +1,27 @@
> +# This file mimicks top-levevl/default.nix, and is used to provide default

typo: `top-levevl`  --> `top-level`.
