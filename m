From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] matrix-synapse: 0.27.2 -> 0.27.4
Date: Sun, 22 Apr 2018 03:20:57 +0000
Message-ID: <39285.rc183224390@nixpkgs.nixlore.dev>
In-Reply-To: <39285.patch.9c194b1b63ff@nixpkgs.nixlore.dev>
References: <39285@nixpkgs.nixlore.dev> <39285.patch.9c194b1b63ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39285#discussion_r183224390
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frozendict/default.nix b/pkgs/development/python-modules/frozendict/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "frozendict";
> +  version = "1.2";
> +  name = "${pname}-${version}";

Drop name
