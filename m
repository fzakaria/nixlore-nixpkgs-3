From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frotz: init at 2.44
Date: Mon, 17 Oct 2016 07:26:00 +0000
Message-ID: <19595.rc83588201@nixpkgs.nixlore.dev>
In-Reply-To: <19595.rc83553155@nixpkgs.nixlore.dev>
References: <19595@nixpkgs.nixlore.dev> <19595.rc83553155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19595#discussion_r83588201
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frotz/default.nix b/pkgs/games/frotz/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchgit, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2.44";
> +  name = "frotz-${version}";
> +
> +  src = fetchgit {

Huh!  My mistake on multiple counts, then.
