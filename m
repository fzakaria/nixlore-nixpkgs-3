From: "mbode" <mbode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: init at 3.0.3
Date: Wed, 14 Mar 2018 18:31:37 +0000
Message-ID: <34361.rc174565713@nixpkgs.nixlore.dev>
In-Reply-To: <34361.rc174441729@nixpkgs.nixlore.dev>
References: <34361@nixpkgs.nixlore.dev> <34361.rc174441729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34361#discussion_r174565713
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/doitlive/default.nix b/pkgs/tools/misc/doitlive/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub
> +, pkgs, python3Packages }:
> +
> +python3Packages.buildPythonApplication rec {
> +  name = "doitlive-${version}";
> +  version = "3.0.3";
> +
> +  src = fetchFromGitHub {

done
