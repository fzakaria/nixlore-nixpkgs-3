From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azimuth: init at 1.0.2
Date: Thu, 11 Apr 2019 21:05:50 +0000
Message-ID: <59071.rc274658294@nixpkgs.nixlore.dev>
In-Reply-To: <59071.patch.9433bcce21d2@nixpkgs.nixlore.dev>
References: <59071@nixpkgs.nixlore.dev> <59071.patch.9433bcce21d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59071#discussion_r274658294
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/azimuth/default.nix b/pkgs/games/azimuth/default.nix
> @@ -0,0 +1,64 @@
> +{ stdenv, fetchFromGitHub, SDL }:
> +
> +stdenv.mkDerivation rec {
> +  name = "azimuth";

`pname = "azimuth";`
