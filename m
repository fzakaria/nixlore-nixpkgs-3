From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jupyter-repo2docker: init at 0.6.0
Date: Tue, 18 Sep 2018 18:21:42 +0000
Message-ID: <46671.rc218542619@nixpkgs.nixlore.dev>
In-Reply-To: <46671.rc218510217@nixpkgs.nixlore.dev>
References: <46671@nixpkgs.nixlore.dev> <46671.rc218510217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46671#discussion_r218542619
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-repo2docker/default.nix b/pkgs/development/python-modules/jupyter-repo2docker/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, pkgs

Note we don't really have a convention/tradition on this yet.
