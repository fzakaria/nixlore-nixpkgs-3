From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-music-scripts: fix build
Date: Wed, 03 Jul 2019 02:52:41 +0000
Message-ID: <64221.rc299758355@nixpkgs.nixlore.dev>
In-Reply-To: <64221.rc299757686@nixpkgs.nixlore.dev>
References: <64221@nixpkgs.nixlore.dev> <64221.rc299757686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64221#discussion_r299758355
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loguru/default.nix b/pkgs/development/python-modules/loguru/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchPypi, isPy2, pytest, colorama }:
> +
> +buildPythonPackage rec {
> +  pname = "loguru";
> +  version = "0.3.0";
> +disabled = isPy2

Sorry, I should have looked more carefully.
