From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peervpn: init at 0.044
Date: Sat, 29 Oct 2016 14:09:05 +0000
Message-ID: <19971.rc85640694@nixpkgs.nixlore.dev>
In-Reply-To: <19971.patch.80c983fc6b17@nixpkgs.nixlore.dev>
References: <19971@nixpkgs.nixlore.dev> <19971.patch.80c983fc6b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19971#discussion_r85640694
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/peervpn/default.nix b/pkgs/tools/networking/peervpn/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchurl, openssl
> +, zlib
> +}:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  name = "peervpn-0-044";

I would use `peervpn-0.044` even though it can be not used in the download url.
