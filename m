From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ingen: svn 5675 -> unstable 2016-10-29
Date: Wed, 02 Nov 2016 12:29:49 +0000
Message-ID: <20039.rc86129960@nixpkgs.nixlore.dev>
In-Reply-To: <20039@nixpkgs.nixlore.dev>
References: <20039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20039#discussion_r86129960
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

git -> unstable
