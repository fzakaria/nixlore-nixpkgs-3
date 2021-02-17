From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Wed, 17 Feb 2021 12:02:29 +0000
Message-ID: <76233.rc577555209@nixpkgs.nixlore.dev>
In-Reply-To: <76233.rc360863426@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev> <76233.rc360863426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#discussion_r577555209
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation {
>    meta = with stdenv.lib; {
>      description = "NVIDIA CUDA Deep Neural Network library (cuDNN)";
>      homepage = "https://developer.nvidia.com/cudnn";
> -    license = licenses.unfree;

@knedlsepp the comment you mentioned points to https://github.com/conda-forge/cudatoolkit-feedstock/pull/10/files, which supposedly contains a link to an Nvidia bug tracker(?) with with an approval of the Conda package by Nvidia (http://nvbugs/3052604). However, that link is truncated/garbled. Any guess what the right form of that link is supposed to be?
