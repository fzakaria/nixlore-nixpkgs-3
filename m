From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensans-ttf: change source to salsa, rename to open-sans
Date: Tue, 04 Dec 2018 22:35:32 +0000
Message-ID: <51529.rc238866661@nixpkgs.nixlore.dev>
In-Reply-To: <51529.patch.f5e664f805b1@nixpkgs.nixlore.dev>
References: <51529@nixpkgs.nixlore.dev> <51529.patch.f5e664f805b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51529#discussion_r238866661
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/open-sans/default.nix b/pkgs/data/fonts/open-sans/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitLab }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "open-sans";
> +  version = "1.11";

This version has been noted in their repository.
