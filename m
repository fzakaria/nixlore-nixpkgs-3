From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.livelossplot: init at v0.5.0
Date: Sun, 23 Feb 2020 18:58:45 +0000
Message-ID: <77281.rc383029415@nixpkgs.nixlore.dev>
In-Reply-To: <77281.patch.43d6898ea2dd@nixpkgs.nixlore.dev>
References: <77281@nixpkgs.nixlore.dev> <77281.patch.43d6898ea2dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77281#discussion_r383029415
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/livelossplot/default.nix b/pkgs/development/python-modules/livelossplot/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, matplotlib, notebook }:
> +
> +buildPythonPackage rec {
> +  pname = "livelossplot";
> +  version = "unstable-2019-10-28";

Why not use https://github.com/stared/livelossplot/releases/tag/v.0.4.1 ? It's only 11 commits behind `master`.
