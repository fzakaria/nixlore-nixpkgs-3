From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotsies: init
Date: Wed, 12 Jul 2017 10:30:58 +0000
Message-ID: <27317.rc126919529@nixpkgs.nixlore.dev>
In-Reply-To: <27317.patch.c2d75b28ec55@nixpkgs.nixlore.dev>
References: <27317@nixpkgs.nixlore.dev> <27317.patch.c2d75b28ec55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27317#discussion_r126919529
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dotsies/default.nix b/pkgs/data/fonts/dotsies/default.nix
> @@ -0,0 +1,63 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "dotsies";

Since there is no version number a date would be useful.
