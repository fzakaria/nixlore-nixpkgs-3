From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: init at 3.0.3
Date: Wed, 14 Mar 2018 18:33:56 +0000
Message-ID: <34361.rc174566480@nixpkgs.nixlore.dev>
In-Reply-To: <34361.patch.2217c706d48d@nixpkgs.nixlore.dev>
References: <34361@nixpkgs.nixlore.dev> <34361.patch.2217c706d48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34361#discussion_r174566480
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/doitlive/default.nix b/pkgs/tools/misc/doitlive/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, pythonPackages }:
> +
> +pythonPackages.buildPythonApplication rec {
> +  name = "${pname}-${version}";

drop this line
