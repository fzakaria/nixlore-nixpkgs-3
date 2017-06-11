From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmi: init at 3e4114
Date: Sun, 11 Jun 2017 12:06:02 +0000
Message-ID: <26162.rc121279697@nixpkgs.nixlore.dev>
In-Reply-To: <26162.patch.b03bdc33ac23@nixpkgs.nixlore.dev>
References: <26162@nixpkgs.nixlore.dev> <26162.patch.b03bdc33ac23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26162#discussion_r121279697
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, xen, which, autoreconfHook, fetchFromGitHub, yacc, bison, flex, glib, libtool, autoconf, automake, pkgconfig, libvirt }:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  name = "libvirt-${version}";

Should be libvmi.
