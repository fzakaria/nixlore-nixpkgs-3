From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Wed, 08 Aug 2018 07:38:49 +0000
Message-ID: <44632.rc208483672@nixpkgs.nixlore.dev>
In-Reply-To: <44632.patch.f32e9a34c8d0@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev> <44632.patch.f32e9a34c8d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#discussion_r208483672
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/mingwrt/default.nix b/pkgs/os-specific/windows/mingwrt/default.nix
> @@ -1,7 +1,15 @@
> -{ stdenv, callPackage }:
> +{ stdenv, callPackage, lib, fetchurl }:

it looks like callPackage is not needed anymore
