From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Fri, 19 Jul 2019 06:58:11 +0000
Message-ID: <64962.rc305223698@nixpkgs.nixlore.dev>
In-Reply-To: <64962.patch.f6c3edf7a09f@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.patch.f6c3edf7a09f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305223698
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h3/default.nix b/pkgs/development/python-modules/h3/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv
> +, buildPythonPackage
> +, cmake
> +, fetchPypi
> +, pkgs

do not pass in pkgs
