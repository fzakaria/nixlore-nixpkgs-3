From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oblogout: init at 0.2
Date: Sat, 22 Oct 2016 15:16:27 +0000
Message-ID: <19667.rc84578829@nixpkgs.nixlore.dev>
In-Reply-To: <19667.rc84571909@nixpkgs.nixlore.dev>
References: <19667@nixpkgs.nixlore.dev> <19667.rc84571909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19667#discussion_r84578829
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/oblogout/default.nix b/pkgs/tools/X11/oblogout/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, intltool, file, pythonPackages, cairo }:
> +
> +pythonPackages.buildPythonApplication rec {
> +  name = "oblogout-${version}";
> +  version = "0.2";

0.3 is the development version and it has not been released.

I am going to use a snapshot of the repository for the source code, with more recent commits.
