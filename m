From: "DzmitrySudnik" <DzmitrySudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempita: fix broken repo
Date: Tue, 04 Feb 2020 14:38:20 +0000
Message-ID: <79209.rc374707435@nixpkgs.nixlore.dev>
In-Reply-To: <79209.patch.3f710c967d26@nixpkgs.nixlore.dev>
References: <79209@nixpkgs.nixlore.dev> <79209.patch.3f710c967d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79209#discussion_r374707435
X-GitHub-Login: DzmitrySudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempita/default.nix b/pkgs/development/python-modules/tempita/default.nix
> @@ -1,20 +1,18 @@
> -{ lib, buildPythonPackage, fetchFromGitHub, nose }:
> +{ lib, buildPythonPackage, fetchurl, nose }:
>  
>  buildPythonPackage {
>    version = "0.5.3-2016-09-28";

It's "0.5.3" in the sources: https://bitbucket.org/ianb/tempita/src/97392d008cc8/setup.py
