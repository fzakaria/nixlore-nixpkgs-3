From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmsynth: init at 2015-02-07
Date: Wed, 02 Nov 2016 12:29:11 +0000
Message-ID: <20054.rc86129889@nixpkgs.nixlore.dev>
In-Reply-To: <20054.patch.4396ee953611@nixpkgs.nixlore.dev>
References: <20054@nixpkgs.nixlore.dev> <20054.patch.4396ee953611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20054#discussion_r86129889
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fmsynth/default.nix b/pkgs/applications/audio/fmsynth/default.nix
> @@ -0,0 +1,48 @@
> +{ stdenv, fetchFromGitHub, gtkmm2, lv2, lvtk, pkgconfig }:
> +stdenv.mkDerivation rec {
> +  name = "fmsynth-git-${version}";

git -> unstable

No need to change the attribute in `all-packages.nix` since there is no stable version.
