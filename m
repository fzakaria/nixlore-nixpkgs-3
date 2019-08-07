From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-mastodon: init at 1.4.2
Date: Wed, 07 Aug 2019 16:55:10 +0000
Message-ID: <64584.rc311659210@nixpkgs.nixlore.dev>
In-Reply-To: <64584.rc311643933@nixpkgs.nixlore.dev>
References: <64584@nixpkgs.nixlore.dev> <64584.rc311643933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64584#discussion_r311659210
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-mastodon/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-mastodon/default.nix
> @@ -0,0 +1,30 @@
> +{ fetchgit, stdenv, bitlbee, autoreconfHook, pkgconfig, glib }:
> +
> +with stdenv.lib;
> +stdenv.mkDerivation rec {
> +  name = "bitlbee-mastodon-${version}";

I didn't know about that, done.
