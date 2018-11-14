From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autospotting: init at unstable-2018-11-17
Date: Wed, 14 Nov 2018 08:56:08 +0000
Message-ID: <50313.rc233358450@nixpkgs.nixlore.dev>
In-Reply-To: <50313.patch.f2af5debc23f@nixpkgs.nixlore.dev>
References: <50313@nixpkgs.nixlore.dev> <50313.patch.f2af5debc23f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50313#discussion_r233358450
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/autospotting/default.nix b/pkgs/applications/misc/autospotting/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "AutoSpotting-${version}";
> +  version = "unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587";

use a date instead of a hash as version identifier. See the naming guidelines in the Nixpkgs manual.
