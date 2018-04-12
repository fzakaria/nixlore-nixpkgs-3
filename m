From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpy2: unbreak build
Date: Thu, 12 Apr 2018 17:18:25 +0000
Message-ID: <38814.rc181158387@nixpkgs.nixlore.dev>
In-Reply-To: <38814.rc180926052@nixpkgs.nixlore.dev>
References: <38814@nixpkgs.nixlore.dev> <38814.rc180926052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38814#discussion_r181158387
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12491,25 +12490,39 @@ in {
>    rpmfluff = callPackage ../development/python-modules/rpmfluff {};
>  
>    rpy2 = buildPythonPackage rec {

Nothing should be in `python-packages.nix`. Packages are slowly moved out of it.
