From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxel: init at 0.7.2
Date: Mon, 15 Jan 2018 19:31:35 +0000
Message-ID: <33882.rc161600000@nixpkgs.nixlore.dev>
In-Reply-To: <33882.patch.fb1d09467282@nixpkgs.nixlore.dev>
References: <33882@nixpkgs.nixlore.dev> <33882.patch.fb1d09467282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33882#discussion_r161600000
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/goxel/default.nix b/pkgs/applications/graphics/goxel/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, lib, fetchFromGitHub, scons, pkgconfig, wrapGAppsHook
> +, glfw3, gtk3, libpng12 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "goxel-${version}";
> +  version = "v0.7.2";

Version in the package name must start with a digit.
