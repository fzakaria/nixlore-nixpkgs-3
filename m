From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgnurl: reduce size of closure. Remove unnecessary/old dependencies,
Date: Mon, 18 Jan 2021 17:39:58 +0000
Message-ID: <87685.rc559719901@nixpkgs.nixlore.dev>
In-Reply-To: <87685.patch.3fad80580ee6@nixpkgs.nixlore.dev>
References: <87685@nixpkgs.nixlore.dev> <87685.patch.3fad80580ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87685#discussion_r559719901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnurl/default.nix b/pkgs/development/libraries/libgnurl/default.nix
> @@ -1,5 +1,5 @@
> -{ stdenv, fetchurl, libtool, groff, perl, pkgconfig, python2, zlib, gnutls,
> -  libidn2, libunistring, nghttp2 }:
> +{ stdenv, fetchurl, libtool, perl, pkgconfig, python3, zlib, gnutls,
> +  libidn2, libunistring }:

```suggestion
{ stdenv, fetchurl, libtool, perl, pkgconfig, python3, zlib, gnutls
, libidn2, libunistring }:
```
