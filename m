From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Thu, 21 Feb 2019 18:08:02 +0000
Message-ID: <51733.rc259049653@nixpkgs.nixlore.dev>
In-Reply-To: <51733.rc259028442@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.rc259028442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r259049653
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/libnvc.nix b/pkgs/applications/virtualization/nvidia-docker/libnvc.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, lib, fetchFromGitHub, fetchurl, libelf, libcap, libseccomp }:
> +
> +with lib; let
> +
> +  nvidia-modprobe = fetchurl {
> +    url = "https://github.com/NVIDIA/nvidia-modprobe/archive/396.51.tar.gz";

Done, I copy it manually now and chmod below.
