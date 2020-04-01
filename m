From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] raylib: Init at 2.6.0
Date: Wed, 01 Apr 2020 11:19:37 +0000
Message-ID: <83861.rc401540434@nixpkgs.nixlore.dev>
In-Reply-To: <83861.patch.6628a58e271d@nixpkgs.nixlore.dev>
References: <83861@nixpkgs.nixlore.dev> <83861.patch.6628a58e271d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83861#discussion_r401540434
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -0,0 +1,30 @@
> +with import <nixpkgs> { };
> +
> +stdenv.mkDerivation {
> +  pname = "raylib";
> +  version = "2.6.0";
> +
> +  src = fetchurl {

`fetchFromGitHub` here.
