From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppclean: 2018-05-12 -> 0.13
Date: Fri, 09 Aug 2019 22:14:00 +0000
Message-ID: <66373.rc312663522@nixpkgs.nixlore.dev>
In-Reply-To: <66373.rc312663358@nixpkgs.nixlore.dev>
References: <66373@nixpkgs.nixlore.dev> <66373.rc312663358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66373#discussion_r312663522
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cppclean/default.nix b/pkgs/development/tools/cppclean/default.nix
> @@ -3,14 +3,14 @@
>  with python3Packages;
>  
>  buildPythonApplication rec {
> -  name = "cppclean-unstable-${version}";
> -  version = "2018-05-12";
> +  name = "cppclean-${version}";

buildPythonPackage allows for just the pname to be passed.
