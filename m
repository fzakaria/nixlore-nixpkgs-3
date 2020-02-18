From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mps-youtube: 0.2.8 -> unstable-2020-01-28
Date: Tue, 18 Feb 2020 08:58:44 +0000
Message-ID: <80269.rc380533913@nixpkgs.nixlore.dev>
In-Reply-To: <80269.patch.cc5ba544dad6@nixpkgs.nixlore.dev>
References: <80269@nixpkgs.nixlore.dev> <80269.patch.cc5ba544dad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80269#discussion_r380533913
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mps-youtube/default.nix b/pkgs/applications/misc/mps-youtube/default.nix
> @@ -1,17 +1,16 @@
> -{ lib, buildPythonPackage, fetchFromGitHub, isPy3k
> -, pafy
> -}:
> +{ lib, pythonPackages, fetchFromGitHub }:

use python3Packages here
