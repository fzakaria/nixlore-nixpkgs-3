From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Various GNOME leaf package updates
Date: Wed, 20 Nov 2019 01:56:31 +0000
Message-ID: <73790.rc348258641@nixpkgs.nixlore.dev>
In-Reply-To: <73790.r319468125@nixpkgs.nixlore.dev>
References: <73790@nixpkgs.nixlore.dev> <73790.r319468125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73790#discussion_r348258641
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/BabelGladeExtractor/default.nix b/pkgs/development/python-modules/BabelGladeExtractor/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, Babel
> +, lxml
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "BabelGladeExtractor";

:slightly_frowning_face: aww, forgot to mention to rename this one as well.
