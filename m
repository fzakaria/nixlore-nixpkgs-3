From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tahoe-lafs: 1.13.0 -> unstable-2019-04-08
Date: Wed, 10 Apr 2019 13:41:55 +0000
Message-ID: <59258.rc273965118@nixpkgs.nixlore.dev>
In-Reply-To: <59258.patch.def4f044c93c@nixpkgs.nixlore.dev>
References: <59258@nixpkgs.nixlore.dev> <59258.patch.def4f044c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59258#discussion_r273965118
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txaio/default.nix b/pkgs/development/python-modules/txaio/default.nix
> @@ -18,7 +18,7 @@ buildPythonPackage rec {
>    '';
>  
>    # Needs some fixing for 3.7
> -  doCheck = !isPy37;
> +  doCheck = !isPy3k;

Why did you change this?
