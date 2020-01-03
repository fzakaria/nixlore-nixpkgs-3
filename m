From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add many new pythonPackages
Date: Fri, 03 Jan 2020 19:32:06 +0000
Message-ID: <76631.rc362932828@nixpkgs.nixlore.dev>
In-Reply-To: <76631.rc362914557@nixpkgs.nixlore.dev>
References: <76631@nixpkgs.nixlore.dev> <76631.rc362914557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76631#discussion_r362932828
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
> @@ -1,33 +1,25 @@
> [...]
> +{ buildPythonPackage
> +, fetchPypi
> +, lib
>  }:
>  
>  buildPythonPackage rec {
>    pname = "mysql-connector";
> -  version = "8.0.18";

@FRidh we are already on the newer one https://gitlab.com/fluidattacks/asserts/blob/master/setup.py#L97 :)
