From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: init at unstable-2019-07-28
Date: Tue, 30 Jul 2019 03:34:37 +0000
Message-ID: <65567.rc308520634@nixpkgs.nixlore.dev>
In-Reply-To: <65567.patch.983c30f5ab3f@nixpkgs.nixlore.dev>
References: <65567@nixpkgs.nixlore.dev> <65567.patch.983c30f5ab3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65567#discussion_r308520634
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchgit, cmake, gcc, SDL2, SDL2_mixer, SDL2_ttf, libsodium, pkg-config }:
> +stdenv.mkDerivation rec {
> +  version = "0.5.0-SNAPSHOT";
> +  name = "devilutionx-${version}";
> +  rev = "b2f358874705598ec139f290b21e340c73d250f6"; # current master
> +
> +  src = fetchgit {

No `fetchFromGitHub`?
