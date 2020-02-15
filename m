From: "dirkx" <dirkx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redwax-modules: 0.2.1 -> 0.2.2/0.2.3
Date: Sat, 15 Feb 2020 17:30:33 +0000
Message-ID: <80182.rc379844479@nixpkgs.nixlore.dev>
In-Reply-To: <80182.rc379842576@nixpkgs.nixlore.dev>
References: <80182@nixpkgs.nixlore.dev> <80182.rc379842576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80182#discussion_r379844479
X-GitHub-Login: dirkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_ca/default.nix b/pkgs/servers/http/apache-modules/mod_ca/default.nix
> @@ -1,16 +1,16 @@
> -{ stdenv, fetchurl, pkgconfig, apacheHttpd, openssl, openldap }:
> +{ stdenv, fetchurl, apacheHttpd, pkgs, pkgconfig }:

Ah sorry - so I went the wrong direction ? I noticed other recent packages doing exactly this; and thought this was the new norm to simplify things. 

Will revert back & make it explicit. Apologies.
