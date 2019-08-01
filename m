From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: init at unstable-2019-07-28
Date: Thu, 01 Aug 2019 11:58:43 +0000
Message-ID: <65567.rc309659907@nixpkgs.nixlore.dev>
In-Reply-To: <65567.rc308520549@nixpkgs.nixlore.dev>
References: <65567@nixpkgs.nixlore.dev> <65567.rc308520549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65567#discussion_r309659907
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchgit, cmake, gcc, SDL2, SDL2_mixer, SDL2_ttf, libsodium, pkg-config }:
> +stdenv.mkDerivation rec {
> +  version = "0.5.0-SNAPSHOT";

Done
