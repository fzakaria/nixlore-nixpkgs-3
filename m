From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho: 2017-10-10 -> 2018-01-01
Date: Fri, 26 Jan 2018 16:04:18 +0000
Message-ID: <34298.rc164149874@nixpkgs.nixlore.dev>
In-Reply-To: <34298.patch.a341e479c2e7@nixpkgs.nixlore.dev>
References: <34298@nixpkgs.nixlore.dev> <34298.patch.a341e479c2e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34298#discussion_r164149874
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/distrho/default.nix b/pkgs/applications/audio/distrho/default.nix
> @@ -2,12 +2,12 @@
>  , libxslt, lv2, pkgconfig, premake3, xorg, ladspa-sdk }:
>  
>  stdenv.mkDerivation rec {
> -  name = "distrho-ports-unstable-2017-10-10";
> +  name = "distrho-ports-unstable-2018-01-01";
>  
>    src = fetchgit {

This PR itself is fine but I would appreciate it if we could change this to use `fetchFromGitHub`.
