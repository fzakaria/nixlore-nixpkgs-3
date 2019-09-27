From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo-python: init at 0.0.15
Date: Fri, 27 Sep 2019 12:06:05 +0000
Message-ID: <69433.rc329039403@nixpkgs.nixlore.dev>
In-Reply-To: <69433.rc328879317@nixpkgs.nixlore.dev>
References: <69433@nixpkgs.nixlore.dev> <69433.rc328879317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69433#discussion_r329039403
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, buildPythonPackage, fetchFromGitHub
> +, click, ecdsa, fido2, intelhex, pyserial, pyusb, requests}:
> +
> + buildPythonPackage rec {
> +  pname = "solo-python";
> +  version = "0.0.15";
> +  format = "flit";
> +

Done
