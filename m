From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcerf: 1.5 -> 1.13
Date: Tue, 01 Oct 2019 15:14:28 +0000
Message-ID: <69218.rc330116021@nixpkgs.nixlore.dev>
In-Reply-To: <69218.patch.447e19f5e1eb@nixpkgs.nixlore.dev>
References: <69218@nixpkgs.nixlore.dev> <69218.patch.447e19f5e1eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69218#discussion_r330116021
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcerf/default.nix b/pkgs/development/libraries/libcerf/default.nix
> @@ -1,16 +1,19 @@
> -{ stdenv, lib, fetchurl }:
> +{ stdenv, lib, fetchurl, cmake, perl }:
>  
> -stdenv.mkDerivation {
> -  name = "libcerf-1.5";
> +stdenv.mkDerivation rec {
> +  pname = "libcerf";
> +  version = "v1.13";

```suggestion
  version = "1.13";
```
