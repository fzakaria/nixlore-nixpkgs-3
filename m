From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cleanup pkgs/top-level/python-packages.nix
Date: Sat, 15 Jul 2017 04:58:01 +0000
Message-ID: <27379.rc127576822@nixpkgs.nixlore.dev>
In-Reply-To: <27379.rc127501132@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev> <27379.rc127501132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379#discussion_r127576822
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame_sdl2/default.nix b/pkgs/development/python-modules/pygame_sdl2/default.nix
> @@ -0,0 +1,34 @@
> +{
> +stdenv, lib, pkgs, buildPythonPackage, fetchFromGitHub,

This one I do really forget to remove.
