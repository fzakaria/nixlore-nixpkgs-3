From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2-cutter: init at 1.1(.0), radare2 qt gui
Date: Fri, 19 Jan 2018 20:41:09 +0000
Message-ID: <33198.rc162727204@nixpkgs.nixlore.dev>
In-Reply-To: <33198@nixpkgs.nixlore.dev>
References: <33198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33198#discussion_r162727204
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cutter/default.nix b/pkgs/development/tools/analysis/cutter/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchFromGitHub, fetchpatch, qmake, pkgconfig, qtbase, qtsvg, radare2 }:
> +
> +
> +let tag = "1.1"; in
> +stdenv.mkDerivation rec {
> +  name = "r2-cutter-${version}";
> +  version = "${tag}.0";

Why do you add `.0` to the version number?
