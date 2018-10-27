From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pre-commit and its dependencies
Date: Sat, 27 Oct 2018 12:54:29 +0000
Message-ID: <49163.rc228712099@nixpkgs.nixlore.dev>
In-Reply-To: <49163.patch.3b93708f4f7f@nixpkgs.nixlore.dev>
References: <49163@nixpkgs.nixlore.dev> <49163.patch.3b93708f4f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49163#discussion_r228712099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11054,6 +11054,11 @@ EOF
>      inherit python;
>    })).python;
>  
> +  importlib-metadata = callPackage ../development/python-modules/importlib-metadata { };
> +  importlib-resources = callPackage ../development/python-modules/importlib-resources { };
> +  setuptools-markdown = callPackage ../development/python-modules/setuptools-markdown { };
> +  pre-commit = callPackage ../development/python-modules/pre-commit { };

This file should be sorted alphabetically.
