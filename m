From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macropy: init at 1.10b2
Date: Tue, 07 May 2019 20:08:09 +0000
Message-ID: <61094.rc281809330@nixpkgs.nixlore.dev>
In-Reply-To: <61094.rc281801578@nixpkgs.nixlore.dev>
References: <61094@nixpkgs.nixlore.dev> <61094.rc281801578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61094#discussion_r281809330
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/macropy/default.nix b/pkgs/development/python-modules/macropy/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, python
> +, isPy27
> +}:

What is the typical way that this is done?
