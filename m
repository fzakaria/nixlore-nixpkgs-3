From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] EZminc: 2017-08-29 -> 2019-07-25; unbreak ezminc and pyezminc
Date: Tue, 22 Oct 2019 19:35:12 +0000
Message-ID: <71708.rc337710088@nixpkgs.nixlore.dev>
In-Reply-To: <71708.patch.12518bf0ea19@nixpkgs.nixlore.dev>
References: <71708@nixpkgs.nixlore.dev> <71708.patch.12518bf0ea19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71708#discussion_r337710088
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/EZminc/default.nix b/pkgs/applications/science/biology/EZminc/default.nix
> @@ -1,16 +1,16 @@
> -{ stdenv, fetchFromGitHub, cmake, libminc, bicpl, itk, fftwFloat, gsl }:
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, libminc, bicpl, itk, fftwFloat, gsl }:
>  
>  stdenv.mkDerivation rec { pname = "EZminc";

```suggestion
stdenv.mkDerivation rec { 
  pname = "EZminc";
```
