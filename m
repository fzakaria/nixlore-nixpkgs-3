From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueberzug: init at 18.1.5
Date: Mon, 23 Dec 2019 16:39:54 +0000
Message-ID: <75442.rc360941782@nixpkgs.nixlore.dev>
In-Reply-To: <75442.rc360884251@nixpkgs.nixlore.dev>
References: <75442@nixpkgs.nixlore.dev> <75442.rc360884251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75442#discussion_r360941782
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ueberzug/default.nix b/pkgs/development/python-modules/ueberzug/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchPypi
> +, libX11, libXext
> +, attrs, docopt, pillow, psutil, xlib }:
> +
> +buildPythonPackage rec {
> +  pname = "ueberzug";
> +  version = "18.1.5";
> +

yep, this fails to build on python2
