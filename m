From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Mon, 07 Jan 2019 22:53:22 +0000
Message-ID: <53599.rc245826204@nixpkgs.nixlore.dev>
In-Reply-To: <53599@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245826204
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit/default.nix b/pkgs/development/python-modules/pre-commit/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder

This is already packaged as an application https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/git-and-tools/pre-commit/default.nix
Though this has some nice improvements.

Why was this added as a python-module?
