From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Fri, 04 Jan 2019 22:40:11 +0000
Message-ID: <53422.rc245440341@nixpkgs.nixlore.dev>
In-Reply-To: <53422.r189554023@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev> <53422.r189554023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#discussion_r245440341
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snappy/default.nix b/pkgs/development/python-modules/python-snappy/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, buildPythonPackage, pythonPackages, fetchFromGitHub, snappy, cffi }:
> +
> +buildPythonPackage rec {
> +  name = "python-snappy";

pname
