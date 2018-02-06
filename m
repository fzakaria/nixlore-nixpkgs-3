From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Tue, 06 Feb 2018 08:32:10 +0000
Message-ID: <34642.rc166217093@nixpkgs.nixlore.dev>
In-Reply-To: <34642.patch.0725d666d6ee@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev> <34642.patch.0725d666d6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#discussion_r166217093
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patator/default.nix b/pkgs/development/python-modules/patator/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, buildPythonPackage, isPy3k, python3Packages, fetchPypi }:

Don't pass in the package set; instead pass in individual requirements.
