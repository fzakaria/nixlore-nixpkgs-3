From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtail: 3.0.0-rc4 -> 3.0.0-rc34
Date: Sat, 29 Feb 2020 14:41:03 +0000
Message-ID: <79356.rc386032443@nixpkgs.nixlore.dev>
In-Reply-To: <79356.patch.0ac00f0d3082@nixpkgs.nixlore.dev>
References: <79356@nixpkgs.nixlore.dev> <79356.patch.0ac00f0d3082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79356#discussion_r386032443
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/mtail/default.nix b/pkgs/servers/monitoring/mtail/default.nix
> @@ -1,22 +1,25 @@
> [...]
> +{ lib, fetchFromGitHub, buildGoModule }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {
>    pname = "mtail";
> -  version = "3.0.0-rc4";
> +  version = "3.0.0-rc34";
>    goPackagePath = "github.com/google/mtail";

This is not needed with `buildGoModule`.

```suggestion
```
