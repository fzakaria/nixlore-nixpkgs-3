From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyjade: move to own file and fix homepage
Date: Sat, 10 Mar 2018 11:04:24 +0000
Message-ID: <36731.rc173619264@nixpkgs.nixlore.dev>
In-Reply-To: <36731.rc173619103@nixpkgs.nixlore.dev>
References: <36731@nixpkgs.nixlore.dev> <36731.rc173619103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36731#discussion_r173619264
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjade/default.nix b/pkgs/development/python-modules/pyjade/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pyramid_mako, nose, django, jinja2
> +, tornado, pyramid, Mako, six }:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

Fixed :+1:
