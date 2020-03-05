From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Thu, 05 Mar 2020 16:27:50 +0000
Message-ID: <76233.rc388408947@nixpkgs.nixlore.dev>
In-Reply-To: <76233.rc360863398@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev> <76233.rc360863398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#discussion_r388408947
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -214,7 +214,6 @@ stdenv.mkDerivation rec {
>      description = "A compiler for NVIDIA GPUs, math libraries, and tools";
>      homepage = "https://developer.nvidia.com/cuda-toolkit";
>      platforms = [ "x86_64-linux" ];
> -    license = licenses.unfree;

Good thought, xbreak! I've reached out to Nvidia asking to confirm this interpretation.
