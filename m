From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picard: add optional qtmultimedia dependency
Date: Fri, 27 Mar 2020 10:50:05 +0000
Message-ID: <83482.rc399179816@nixpkgs.nixlore.dev>
In-Reply-To: <83482.rc399158537@nixpkgs.nixlore.dev>
References: <83482@nixpkgs.nixlore.dev> <83482.rc399158537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83482#discussion_r399179816
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
> @@ -1,7 +1,12 @@
> -{ stdenv, python3Packages, fetchFromGitHub, gettext, chromaprint, qt5 }:
> +{ stdenv, python3Packages, fetchFromGitHub, gettext, chromaprint, qt5, enablePlayback ? false }:

I'm for enable-by-default, but I don't see any playback features in the new build or the changelog.
