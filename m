From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Thu, 27 Oct 2016 23:59:07 +0000
Message-ID: <19936.rc85451906@nixpkgs.nixlore.dev>
In-Reply-To: <19936.patch.6bf27c2caeb6@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev> <19936.patch.6bf27c2caeb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#discussion_r85451906
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -1,8 +1,6 @@
>  { stdenv, fetchgit, fetchFromGitHub, cmake, pkgconfig, git, python3,
>    python3Packages, glslang, spirv-tools, x11, libxcb, wayland }:
>  
> -assert stdenv.system == "x86_64-linux";

Working on non-linux platforms now?
