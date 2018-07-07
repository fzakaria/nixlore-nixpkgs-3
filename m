From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkspell3: add valaSupport
Date: Sat, 07 Jul 2018 10:21:31 +0000
Message-ID: <43129.rc200808641@nixpkgs.nixlore.dev>
In-Reply-To: <43129.rc200804791@nixpkgs.nixlore.dev>
References: <43129@nixpkgs.nixlore.dev> <43129.rc200804791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43129#discussion_r200808641
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkspell/3.nix b/pkgs/development/libraries/gtkspell/3.nix
> @@ -1,4 +1,4 @@
> -{stdenv, fetchurl, gtk3, aspell, pkgconfig, enchant, isocodes, intltool, gobjectIntrospection}:
> +{stdenv, fetchurl, gtk3, aspell, pkgconfig, enchant, isocodes, intltool, gobjectIntrospection, valaSupport ? true, vala_0_40}:

@jtojnar Did the thing
