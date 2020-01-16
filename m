From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsecret: 0.19.1 -> 0.20.0
Date: Thu, 16 Jan 2020 16:53:42 +0000
Message-ID: <77709.rc367534496@nixpkgs.nixlore.dev>
In-Reply-To: <77709.patch.acc1d391560e@nixpkgs.nixlore.dev>
References: <77709@nixpkgs.nixlore.dev> <77709.patch.acc1d391560e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77709#discussion_r367534496
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsecret/default.nix b/pkgs/development/libraries/libsecret/default.nix
> @@ -1,15 +1,23 @@
> -{ stdenv, fetchurl, glib, pkgconfig, gettext, libxslt, python3, docbook_xsl, docbook_xml_dtd_42
> +{ stdenv, fetchurl, fetchpatch, glib, pkgconfig, gettext, libxslt, python3, docbook_xsl, docbook_xml_dtd_42

Maybe getting a bit long? Rewrap?
