From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xmlrunner: init at 1.7.7
Date: Tue, 28 Jan 2020 16:37:47 +0000
Message-ID: <78695.rc371918761@nixpkgs.nixlore.dev>
In-Reply-To: <78695.patch.5978cbe61861@nixpkgs.nixlore.dev>
References: <78695@nixpkgs.nixlore.dev> <78695.patch.5978cbe61861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78695#discussion_r371918761
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmlrunner/default.nix b/pkgs/development/python-modules/xmlrunner/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "xmlrunner";
> +  version = "1.7.7";

This package hasn't seen a release in 5 years.

Plus i think you get the same functionality if you do `pytest --junit-xml=path`
