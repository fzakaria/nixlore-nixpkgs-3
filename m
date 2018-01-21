From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2-cutter: init at 1.1(.0), radare2 qt gui
Date: Sun, 21 Jan 2018 21:43:17 +0000
Message-ID: <33198.rc162826607@nixpkgs.nixlore.dev>
In-Reply-To: <33198.rc162727204@nixpkgs.nixlore.dev>
References: <33198@nixpkgs.nixlore.dev> <33198.rc162727204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33198#discussion_r162826607
X-GitHub-Login: dtzWill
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

Hmm, don't remember.  Something worked better with "full" version specification, maybe some tool I use.  If it seems odd I'll change it :).
