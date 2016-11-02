From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Lv2libs
Date: Wed, 02 Nov 2016 13:00:23 +0000
Message-ID: <20037.rc86135016@nixpkgs.nixlore.dev>
In-Reply-To: <20037.patch.5abcc7d22ad3@nixpkgs.nixlore.dev>
References: <20037@nixpkgs.nixlore.dev> <20037.patch.5abcc7d22ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20037#discussion_r86135016
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lv2/lv2-git.nix b/pkgs/development/libraries/audio/lv2/lv2-git.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchgit, gtk2, libsndfile, pkgconfig, python }:
> +
> +stdenv.mkDerivation rec {
> +  name = "lv2-git-${version}";

unstable
