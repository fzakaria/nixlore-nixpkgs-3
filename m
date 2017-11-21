From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jupyterhub
Date: Tue, 21 Nov 2017 03:23:53 +0000
Message-ID: <31871.rc152171183@nixpkgs.nixlore.dev>
In-Reply-To: <31871.patch.c8300a059687@nixpkgs.nixlore.dev>
References: <31871@nixpkgs.nixlore.dev> <31871.patch.c8300a059687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31871#discussion_r152171183
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-oauth2/default.nix b/pkgs/development/python-modules/python-oauth2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-oauth2";
> +  version = "1.0.1";
> +  name = "${pname}-${version}";

Same here, pname not required.
