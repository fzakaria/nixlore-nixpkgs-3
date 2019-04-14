From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cvxpy
Date: Sun, 14 Apr 2019 23:52:58 +0000
Message-ID: <59518.rc275180459@nixpkgs.nixlore.dev>
In-Reply-To: <59518.patch.53c109ceaf8a@nixpkgs.nixlore.dev>
References: <59518@nixpkgs.nixlore.dev> <59518.patch.53c109ceaf8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59518#discussion_r275180459
X-GitHub-Login: costrouc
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

newline
