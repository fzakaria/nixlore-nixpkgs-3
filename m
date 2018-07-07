From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkspell3: add valaSupport
Date: Sat, 07 Jul 2018 07:01:27 +0000
Message-ID: <43129.rc200804791@nixpkgs.nixlore.dev>
In-Reply-To: <43129.patch.27be6c1e2a45@nixpkgs.nixlore.dev>
References: <43129@nixpkgs.nixlore.dev> <43129.patch.27be6c1e2a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43129#discussion_r200804791
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkspell/3.nix b/pkgs/development/libraries/gtkspell/3.nix
> @@ -1,4 +1,4 @@
> -{stdenv, fetchurl, gtk3, aspell, pkgconfig, enchant, isocodes, intltool, gobjectIntrospection}:
> +{stdenv, fetchurl, gtk3, aspell, pkgconfig, enchant, isocodes, intltool, gobjectIntrospection, valaSupport ? true, vala_0_40}:

Let's just build it always with vala support, it should be pretty small and go to dev output anyway.
