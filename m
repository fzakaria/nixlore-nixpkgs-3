From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 24 Jul 2019 07:30:55 +0000
Message-ID: <64989.rc306664440@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.3d91e7fde081@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.3d91e7fde081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r306664440
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/capturer/default.nix b/pkgs/development/python-modules/capturer/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, humanfriendly, pytest, pytestcov }:
> +
> +buildPythonPackage rec {
> +  pname = "capturer";
> +  version = "2.4";
> +
> +  src = fetchFromGitHub {
> +    owner  = "xolox";

Please don't align in this manner, it's not maintained in nixpkgs.
