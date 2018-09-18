From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jupyter-repo2docker: init at 0.6.0
Date: Tue, 18 Sep 2018 19:07:57 +0000
Message-ID: <46671.rc218557674@nixpkgs.nixlore.dev>
In-Reply-To: <46671.rc218510217@nixpkgs.nixlore.dev>
References: <46671@nixpkgs.nixlore.dev> <46671.rc218510217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46671#discussion_r218557674
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-repo2docker/default.nix b/pkgs/development/python-modules/jupyter-repo2docker/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, pkgs

Thanks for the advice. I have made the change and also forgot that this package only builds for python >= 3.4. So I have disabled the package if less than 3.4.
