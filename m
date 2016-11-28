From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: init at 4.2.0
Date: Mon, 28 Nov 2016 18:23:12 +0000
Message-ID: <19898.rc89845596@nixpkgs.nixlore.dev>
In-Reply-To: <19898.rc88611823@nixpkgs.nixlore.dev>
References: <19898@nixpkgs.nixlore.dev> <19898.rc88611823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19898#discussion_r89845596
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/common.nix b/pkgs/tools/filesystems/irods/common.nix
> @@ -0,0 +1,74 @@
> +{ stdenv, bzip2, zlib, autoconf, automake, cmake, gnumake, help2man , texinfo, libtool , cppzmq , libarchive, avro-cpp, boost, jansson, zeromq, openssl, pam, libiodbc, kerberos, gcc, libcxx, cross, which }:
> +
> +# Common attributes of irods packages
> +
> +with stdenv;
> +
> +# Boost and avro-c++ have to be built with the same stdenv

Someone to help me finalize this package, or merge it as is? My code is maybe not perfect, but I'm ready to learn... if someone can at least point me to the part of the doc that could help me... or, please, merge ;-)
