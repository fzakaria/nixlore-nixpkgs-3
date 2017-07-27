From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Yade: init at 2017.01a
Date: Thu, 27 Jul 2017 10:21:22 +0000
Message-ID: <26873.rc129805261@nixpkgs.nixlore.dev>
In-Reply-To: <26873.patch.488bc5ba36bc@nixpkgs.nixlore.dev>
References: <26873@nixpkgs.nixlore.dev> <26873.patch.488bc5ba36bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26873#discussion_r129805261
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
> @@ -0,0 +1,111 @@
> +{ stdenv, fetchurl, fetchFromGitHub, pkgconfig, cmake, makeWrapper, python27Packages,

is specifically `python27` needed? If both 2.7 and 3.x are supported, use `python` or `pythonPackages`.
