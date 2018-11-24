From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Sat, 24 Nov 2018 09:55:50 +0000
Message-ID: <50834.rc236037590@nixpkgs.nixlore.dev>
In-Reply-To: <50834.rc236032337@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev> <50834.rc236032337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#discussion_r236037590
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

I mean't that derivation names should be lowercase as per the documentation.
