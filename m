From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pygam: init at 0.8.0
Date: Fri, 06 Sep 2019 20:26:52 +0000
Message-ID: <68222.rc321897785@nixpkgs.nixlore.dev>
In-Reply-To: <68222.patch.ad5f497bf552@nixpkgs.nixlore.dev>
References: <68222@nixpkgs.nixlore.dev> <68222.patch.ad5f497bf552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68222#discussion_r321897785
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygam/default.nix b/pkgs/development/python-modules/pygam/default.nix
> @@ -24,6 +24,6 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "A Python implementation of Generalized Additive Models";
>      homepage = https://github.com/dswah/pyGAM;
> -    license = licenses.asl20; # unspecified
> +    license = licenses.asl20; # Apache 2.0

this comment can be removed as it does not add any value
