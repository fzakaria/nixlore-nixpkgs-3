From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Sat, 24 Nov 2018 04:45:47 +0000
Message-ID: <50834.rc236032328@nixpkgs.nixlore.dev>
In-Reply-To: <50834.patch.5f5e3a1bf2e0@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev> <50834.patch.5f5e3a1bf2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#discussion_r236032328
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pyca/default.nix b/pkgs/applications/video/pyca/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, buildPythonApplication, fetchFromGitHub, pycurl, dateutil, configobj, sqlalchemy, sdnotify, flask }:
> +
> +buildPythonApplication rec {
> +  pname = "pyCA";
> +  version = "2.1";

The whitespace here isn't consistent with `sdnotify`.
