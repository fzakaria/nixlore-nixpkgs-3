From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: disable building Qt
Date: Wed, 21 Aug 2019 00:11:14 +0000
Message-ID: <67134.rc315954262@nixpkgs.nixlore.dev>
In-Reply-To: <67134.patch.565a1c8b84de@nixpkgs.nixlore.dev>
References: <67134@nixpkgs.nixlore.dev> <67134.patch.565a1c8b84de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67134#discussion_r315954262
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
> @@ -1,12 +1,16 @@
>  { stdenv, lib, fetchurl, pkgconfig, perl, mkDerivation

```suggestion
{ stdenv, lib, fetchurl, pkgconfig, perl
```
