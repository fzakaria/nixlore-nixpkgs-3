From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Fri, 04 Jan 2019 21:43:32 +0000
Message-ID: <51179.rc245428888@nixpkgs.nixlore.dev>
In-Reply-To: <51179.patch.2e664315a277@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev> <51179.patch.2e664315a277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#discussion_r245428888
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boltons/default.nix b/pkgs/development/python-modules/boltons/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, pytest }:

```suggestion
{ stdenv, buildPythonPackage, fetchFromGitHub, pytest }:

```
