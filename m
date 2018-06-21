From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Libprefixed to multioutput/heimdal
Date: Thu, 21 Jun 2018 04:43:31 +0000
Message-ID: <42295.rc197009467@nixpkgs.nixlore.dev>
In-Reply-To: <42295.rc196981716@nixpkgs.nixlore.dev>
References: <42295@nixpkgs.nixlore.dev> <42295.rc196981716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42295#discussion_r197009467
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -76,14 +66,27 @@ stdenv.mkDerivation rec {
>      (cd lib/hcrypto; make -j $NIX_BUILD_CORES)
>    '';
>  
> +  # FIXME: share/info hits $bin, IDK why, but I decide is to minor to block

info fixed
