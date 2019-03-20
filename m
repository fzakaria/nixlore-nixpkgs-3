From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: 0.12.4 -> 0.13.2
Date: Wed, 20 Mar 2019 10:42:34 +0000
Message-ID: <57176.rc267276785@nixpkgs.nixlore.dev>
In-Reply-To: <57176.patch.225bd7734049@nixpkgs.nixlore.dev>
References: <57176@nixpkgs.nixlore.dev> <57176.patch.225bd7734049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57176#discussion_r267276785
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
> @@ -10,21 +11,31 @@
>  
>  buildPythonPackage rec {
>    pname = "joblib";
> -  version = "0.12.4";
> +  version = "0.13.2";
>  
>    # get full repository inorder to run tests
>    src = fetchFromGitHub {

Tests are now shipped on PyPI.
