From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3 -> 9.3.1
Date: Fri, 02 Mar 2018 20:13:33 +0000
Message-ID: <36228.rc171951700@nixpkgs.nixlore.dev>
In-Reply-To: <36228.patch.93752a8eebfe@nixpkgs.nixlore.dev>
References: <36228@nixpkgs.nixlore.dev> <36228.patch.93752a8eebfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36228#discussion_r171951700
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,22 +1,36 @@
> [...]
> +{ stdenv, lib, fetchFromGitHub, python2Packages, gettext }:
>  
>  python2Packages.buildPythonApplication rec {
>    name = "LinkChecker-${version}";
> -  version = "9.3";
> +  version = "9.3.1";
>  
>    buildInputs = with python2Packages ; [ pytest ];

`checkInputs`
