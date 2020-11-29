From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire-ml: init at 0.1.0
Date: Sun, 29 Nov 2020 00:47:13 +0000
Message-ID: <71513.rc532124824@nixpkgs.nixlore.dev>
In-Reply-To: <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
References: <71513@nixpkgs.nixlore.dev> <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71513#discussion_r532124824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire-ml/default.nix b/pkgs/development/libraries/arrayfire-ml/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, fetchurl, fetchFromGitHub, cmake, pkgconfig, arrayfire }:

```suggestion
{ stdenv, fetchurl, fetchFromGitHub, cmake, pkg-config, arrayfire }:
```
