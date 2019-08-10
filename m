From: "nthorne" <nthorne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppclean: 2018-05-12 -> 0.13
Date: Sat, 10 Aug 2019 16:10:25 +0000
Message-ID: <66373.rc312707887@nixpkgs.nixlore.dev>
In-Reply-To: <66373.rc312652508@nixpkgs.nixlore.dev>
References: <66373@nixpkgs.nixlore.dev> <66373.rc312652508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66373#discussion_r312707887
X-GitHub-Login: nthorne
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
> +  version = "v0.13";

Done (thanks, @jonringer::) )
