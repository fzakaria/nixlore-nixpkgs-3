From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: include Intel's libiomp.so in the MKL RPM unpack
Date: Wed, 19 Dec 2018 20:33:56 +0000
Message-ID: <52543.rc243066015@nixpkgs.nixlore.dev>
In-Reply-To: <52543.patch.c28495ceb727@nixpkgs.nixlore.dev>
References: <52543@nixpkgs.nixlore.dev> <52543.patch.c28495ceb727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52543#discussion_r243066015
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -71,8 +71,6 @@ in buildPythonPackage rec {
>      inherit blasImplementation cfg;
>    };
>  
> -  doCheck = blasImplementation != "mkl";

All of the tests pass just fine now.
