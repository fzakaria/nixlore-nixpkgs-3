From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oblogout: init at 0.2
Date: Sat, 22 Oct 2016 07:15:25 +0000
Message-ID: <19667.rc84571909@nixpkgs.nixlore.dev>
In-Reply-To: <19667.patch.d4fcfb5f4bb5@nixpkgs.nixlore.dev>
References: <19667@nixpkgs.nixlore.dev> <19667.patch.d4fcfb5f4bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19667#discussion_r84571909
X-GitHub-Login: Mic92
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

there is a newer version (0.3) released on launchpad.
