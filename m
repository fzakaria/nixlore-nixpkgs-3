From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Mon, 07 Jan 2019 15:21:55 +0000
Message-ID: <51179.rc245688934@nixpkgs.nixlore.dev>
In-Reply-To: <51179.rc245429415@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev> <51179.rc245429415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#discussion_r245688934
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boltons/default.nix b/pkgs/development/python-modules/boltons/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, pytest }:
> +buildPythonPackage rec {
> +  pname = "boltons";
> +  version = "2018-12-31";

Release doesn't test :(  Date updated, and bumped the commit whilst I was at it.
