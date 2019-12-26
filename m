From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Thu, 26 Dec 2019 06:46:33 +0000
Message-ID: <76233.rc361381820@nixpkgs.nixlore.dev>
In-Reply-To: <76233.rc360863398@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev> <76233.rc360863398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#discussion_r361381820
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -214,7 +214,6 @@ stdenv.mkDerivation rec {
>      description = "A compiler for NVIDIA GPUs, math libraries, and tools";
>      homepage = "https://developer.nvidia.com/cuda-toolkit";
>      platforms = [ "x86_64-linux" ];
> -    license = licenses.unfree;

Maybe we can ask NVIDIA for an exemption/addition. Also I think it would be possible to still distribute them if the modification happens after distribution i.e. on the users machine or the requiring application would contain the additional needed rpaths.
