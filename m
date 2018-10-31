From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dydisnix: init at unstable
Date: Wed, 31 Oct 2018 06:50:21 +0000
Message-ID: <49366.rc229579431@nixpkgs.nixlore.dev>
In-Reply-To: <49366.rc228980027@nixpkgs.nixlore.dev>
References: <49366@nixpkgs.nixlore.dev> <49366.rc228980027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49366#discussion_r229579431
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/disnix/dydisnix/default.nix b/pkgs/tools/package-management/disnix/dydisnix/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, autoconf, automake, libtool , pkgconfig, glib, libxml2, libxslt, getopt, nixUnstable, disnix }:
> +
> +stdenv.mkDerivation {
> +  name = "dydisnix-0.0";

updated, thx
