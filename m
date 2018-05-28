From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectral-cube: init at 0.4.2
Date: Mon, 28 May 2018 11:11:54 +0000
Message-ID: <41168.rc191180003@nixpkgs.nixlore.dev>
In-Reply-To: <41168.patch.3b9a34ff3076@nixpkgs.nixlore.dev>
References: <41168@nixpkgs.nixlore.dev> <41168.patch.3b9a34ff3076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41168#discussion_r191180003
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radio_beam/default.nix b/pkgs/development/python-modules/radio_beam/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, buildPythonPackage
> +, astropy }:
> +
> +buildPythonPackage rec {
> +  pname = "radio_beam";
> +  version = "0.2";
> +
> +  doCheck = false;

Why are the tests disabled? Include a comment in the expression explaining why the tests are disabled.
