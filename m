From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: init at 0.2.0
Date: Wed, 18 Oct 2017 20:45:25 +0000
Message-ID: <30411.rc145536860@nixpkgs.nixlore.dev>
In-Reply-To: <30411.rc145395491@nixpkgs.nixlore.dev>
References: <30411@nixpkgs.nixlore.dev> <30411.rc145395491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30411#discussion_r145536860
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-annex-adapter/default.nix b/pkgs/development/python-modules/git-annex-adapter/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildPythonPackage, isPy3k, fetchPypi, pygit2 }:
> +
> +buildPythonPackage rec {
> +  name = "git-annex-adapter-${version}";
> +  version = "0.2.0";
> +  format = "wheel";

Building right from GitHub now :)
