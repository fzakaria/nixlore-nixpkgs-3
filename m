From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitless: 0.8.5 -> 0.8.6
Date: Thu, 22 Feb 2018 23:09:45 +0000
Message-ID: <35357.rc170122577@nixpkgs.nixlore.dev>
In-Reply-To: <35357.patch.6a9b6a4213d5@nixpkgs.nixlore.dev>
References: <35357@nixpkgs.nixlore.dev> <35357.patch.6a9b6a4213d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35357#discussion_r170122577
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitless/default.nix b/pkgs/applications/version-management/gitless/default.nix
> @@ -1,14 +1,14 @@
>  { fetchFromGitHub, pythonPackages, stdenv }:
>  
>  pythonPackages.buildPythonApplication rec {
> -  ver = "0.8.5";
> +  ver = "0.8.6";
>    name = "gitless-${ver}";

Please specify `pname = "gitless"` istead.
