From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectral-cube: init at 0.4.2
Date: Mon, 28 May 2018 11:12:02 +0000
Message-ID: <41168.rc191180022@nixpkgs.nixlore.dev>
In-Reply-To: <41168.patch.12a46601e9ca@nixpkgs.nixlore.dev>
References: <41168@nixpkgs.nixlore.dev> <41168.patch.12a46601e9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41168#discussion_r191180022
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectral-cube/default.nix b/pkgs/development/python-modules/spectral-cube/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, astropy
> +, radio_beam }:
> +
> +buildPythonPackage rec {
> +  pname = "spectral-cube";
> +  version = "0.4.3";
> +
> +  doCheck = false;

Why are the tests disabled? Include a comment in the expression explaining why the tests are disabled.
