From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cvxpy
Date: Fri, 19 Apr 2019 10:39:56 +0000
Message-ID: <59518.rc276959378@nixpkgs.nixlore.dev>
In-Reply-To: <59518.rc275180459@nixpkgs.nixlore.dev>
References: <59518@nixpkgs.nixlore.dev> <59518.rc275180459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59518#discussion_r276959378
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, fastcache
> +, six
> +, numpy
> +, scipy
> +, nose
> +, lib
> +}:
> +buildPythonPackage rec {

done
