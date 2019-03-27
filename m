From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcodeIntel: 20180807a -> 20190312 (from intel github)
Date: Wed, 27 Mar 2019 14:39:49 +0000
Message-ID: <58438.rc269596822@nixpkgs.nixlore.dev>
In-Reply-To: <58438.patch.ba31c45cbbce@nixpkgs.nixlore.dev>
References: <58438@nixpkgs.nixlore.dev> <58438.patch.ba31c45cbbce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58438#discussion_r269596822
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/microcode/intel.nix b/pkgs/os-specific/linux/microcode/intel.nix
> @@ -1,18 +1,19 @@
> -{ stdenv, fetchurl, libarchive, iucode-tool }:
> +{ stdenv, fetchFromGitHub, libarchive, iucode-tool }:
>  
>  stdenv.mkDerivation rec {
>    name = "microcode-intel-${version}";

```suggestion
```
