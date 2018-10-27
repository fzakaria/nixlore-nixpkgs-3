From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pre-commit and its dependencies
Date: Sat, 27 Oct 2018 12:50:58 +0000
Message-ID: <49163.rc228712029@nixpkgs.nixlore.dev>
In-Reply-To: <49163.patch.3b93708f4f7f@nixpkgs.nixlore.dev>
References: <49163@nixpkgs.nixlore.dev> <49163.patch.3b93708f4f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49163#discussion_r228712029
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit/default.nix b/pkgs/development/python-modules/pre-commit/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, cfgv
> +, python36
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pre_commit";
> +  version = "1.12.0";
> +  name = "${pname}-${version}";

drop this line
