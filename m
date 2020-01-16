From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsecret: 0.19.1 -> 0.20.0
Date: Thu, 16 Jan 2020 17:54:24 +0000
Message-ID: <77709.rc367564311@nixpkgs.nixlore.dev>
In-Reply-To: <77709.rc367534496@nixpkgs.nixlore.dev>
References: <77709@nixpkgs.nixlore.dev> <77709.rc367534496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77709#discussion_r367564311
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsecret/default.nix b/pkgs/development/libraries/libsecret/default.nix
> @@ -1,15 +1,23 @@
> -{ stdenv, fetchurl, glib, pkgconfig, gettext, libxslt, python3, docbook_xsl, docbook_xml_dtd_42
> +{ stdenv, fetchurl, fetchpatch, glib, pkgconfig, gettext, libxslt, python3, docbook_xsl, docbook_xml_dtd_42

I believe this is what is being suggested https://github.com/NixOS/nixpkgs/blob/1177bce848ae759a1fcc9afc2e135adaf41a092a/pkgs/desktops/pantheon/granite/default.nix#L1
