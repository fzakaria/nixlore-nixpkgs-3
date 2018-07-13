From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aws-adfs: init at 0.12.0
Date: Fri, 13 Jul 2018 11:17:17 +0000
Message-ID: <43458.rc202319256@nixpkgs.nixlore.dev>
In-Reply-To: <43458.patch.86d74a89864d@nixpkgs.nixlore.dev>
References: <43458@nixpkgs.nixlore.dev> <43458.patch.86d74a89864d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43458#discussion_r202319256
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-adfs/default.nix b/pkgs/development/python-modules/aws-adfs/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonPackages, isPy3k

no `pythonPackages`
