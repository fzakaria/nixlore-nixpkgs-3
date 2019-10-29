From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update pypi2nix
Date: Tue, 29 Oct 2019 22:23:07 +0000
Message-ID: <72052.rc340354260@nixpkgs.nixlore.dev>
In-Reply-To: <72052.rc339770835@nixpkgs.nixlore.dev>
References: <72052@nixpkgs.nixlore.dev> <72052.rc339770835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72052#discussion_r340354260
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsley/default.nix b/pkgs/development/python-modules/parsley/default.nix
> @@ -0,0 +1,20 @@
> +{ buildPythonPackage
> +, fetchPypi
> +, stdenv

fixed
