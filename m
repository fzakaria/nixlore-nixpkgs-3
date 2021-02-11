From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Thu, 11 Feb 2021 12:38:17 +0000
Message-ID: <76233.rc574468390@nixpkgs.nixlore.dev>
In-Reply-To: <76233.rc360863398@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev> <76233.rc360863398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#discussion_r574468390
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -214,7 +214,6 @@ stdenv.mkDerivation rec {
>      description = "A compiler for NVIDIA GPUs, math libraries, and tools";
>      homepage = "https://developer.nvidia.com/cuda-toolkit";
>      platforms = [ "x86_64-linux" ];
> -    license = licenses.unfree;

@tbenst did you hear anything back?
