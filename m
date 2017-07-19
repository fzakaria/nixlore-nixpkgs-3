From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotsies: init
Date: Wed, 19 Jul 2017 16:45:36 +0000
Message-ID: <27317.rc128302177@nixpkgs.nixlore.dev>
In-Reply-To: <27317.rc126920122@nixpkgs.nixlore.dev>
References: <27317@nixpkgs.nixlore.dev> <27317.rc126920122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27317#discussion_r128302177
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dotsies/default.nix b/pkgs/data/fonts/dotsies/default.nix
> @@ -0,0 +1,63 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "dotsies";
> +
> +  regular = fetchurl {
> +    name = "dotsies-regular";
> +    url = "http://dotsies.org/Dotsies.ttf";

Unfortunately, the author does'nt answer on [twitter](https://twitter.com/erictapen/status/885264205112377344). There seems to be no activity since 2013.

As I can't ask him wether redistribution is allowed and nixpkgs needs a stable URL, I'll close that issue. If the author by chance answers, I will reopen it.
