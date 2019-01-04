From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Fri, 04 Jan 2019 21:46:01 +0000
Message-ID: <51179.rc245429415@nixpkgs.nixlore.dev>
In-Reply-To: <51179.patch.2e664315a277@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev> <51179.patch.2e664315a277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#discussion_r245429415
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boltons/default.nix b/pkgs/development/python-modules/boltons/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, pytest }:
> +buildPythonPackage rec {
> +  pname = "boltons";
> +  version = "2018-12-31";

I think the date of this commit is different https://github.com/mahmoud/boltons/commit/62fa806d9c86daf3f8c23e807cd853db2567b179

Also why not use the a release https://github.com/mahmoud/boltons/releases/tag/18.0.1?
