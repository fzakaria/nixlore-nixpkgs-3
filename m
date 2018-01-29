From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: init at 3.0.3
Date: Mon, 29 Jan 2018 01:55:14 +0000
Message-ID: <34361.rc164323218@nixpkgs.nixlore.dev>
In-Reply-To: <34361@nixpkgs.nixlore.dev>
References: <34361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34361#discussion_r164323218
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doitlive/default.nix b/pkgs/development/python-modules/doitlive/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonApplication, fetchPypi,
> + click, ipython
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "doitlive";
> +  name = "${pname}-${version}";

no `name`
