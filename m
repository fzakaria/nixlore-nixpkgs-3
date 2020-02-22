From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mariadb: 10.3.20 -> 10.3.22
Date: Sat, 22 Feb 2020 08:32:13 +0000
Message-ID: <79350.rc382897269@nixpkgs.nixlore.dev>
In-Reply-To: <79350.rc382896100@nixpkgs.nixlore.dev>
References: <79350@nixpkgs.nixlore.dev> <79350.rc382896100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79350#discussion_r382897269
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -1,7 +1,9 @@
>  { stdenv, fetchurl, fetchFromGitHub, cmake, pkgconfig, makeWrapper, ncurses, zlib, xz, lzo, lz4, bzip2, snappy
>  , libiconv, openssl, pcre, boost, judy, bison, libxml2, libkrb5, linux-pam, curl
> -, libaio, libevent, jemalloc, cracklib, systemd, numactl, perl
> +, libaio, libevent, jemalloc, cracklib, systemd, perl
>  , fixDarwinDylibNames, cctools, CoreServices, less
> +, withNUMA ? true, numactl

Fixed
