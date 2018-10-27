From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pre-commit and its dependencies
Date: Sat, 27 Oct 2018 12:54:45 +0000
Message-ID: <49163.rc228712105@nixpkgs.nixlore.dev>
In-Reply-To: <49163.patch.3b93708f4f7f@nixpkgs.nixlore.dev>
References: <49163@nixpkgs.nixlore.dev> <49163.patch.3b93708f4f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49163#discussion_r228712105
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-markdown/default.nix b/pkgs/development/python-modules/setuptools-markdown/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, recursivePthLoader
> +, pypandoc
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "setuptools-markdown";
> +  version = "0.2";
> +  name = "setuptools_markdown";

drop this line
