From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alure2: init at unstable-2019-09-21
Date: Sat, 11 Jan 2020 14:01:14 +0000
Message-ID: <76635.rc365522850@nixpkgs.nixlore.dev>
In-Reply-To: <76635.patch.86c0e79add90@nixpkgs.nixlore.dev>
References: <76635@nixpkgs.nixlore.dev> <76635.patch.86c0e79add90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76635#discussion_r365522850
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alure2/default.nix b/pkgs/development/libraries/alure2/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, cmake, openal, libvorbis, opusfile, libsndfile }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "alure2";
> +  version = "unstable-2019-09-21";

A new commit has been pushed. If you would like to update to that feel free.
