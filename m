From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: zc.buildout-nix: 2.5.0 -> 2.5.3
Date: Thu, 29 Sep 2016 07:06:27 +0000
Message-ID: <19068.rc81075961@nixpkgs.nixlore.dev>
In-Reply-To: <19068.patch.724cf2099ec5@nixpkgs.nixlore.dev>
References: <19068@nixpkgs.nixlore.dev> <19068.patch.724cf2099ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19068#discussion_r81075961
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildout-nix/default.nix b/pkgs/development/python-modules/buildout-nix/default.nix
> @@ -1,11 +1,11 @@
> [...]
>  buildPythonPackage {
> -  name = "zc.buildout-nix-2.5.0";
> +  name = "zc.buildout-nix-2.5.3";
>  
> -  src = fetchurl {
> -    url = "mirror://pypi/z/zc.buildout/zc.buildout-2.5.0.tar.gz";
> -    sha256 = "721bd2231a9f01f2d5c14f3adccb3385f85b093ee05b18d15d0ff2b9f1f1bd02";
> +  src = pkgs.fetchurl {

pkgs. shouldn't be here
