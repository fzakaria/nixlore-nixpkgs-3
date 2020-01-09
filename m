From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.14.1 -> 2.15.1
Date: Thu, 09 Jan 2020 20:45:20 +0000
Message-ID: <77305.rc364951629@nixpkgs.nixlore.dev>
In-Reply-To: <77305.patch.5aac98852e09@nixpkgs.nixlore.dev>
References: <77305@nixpkgs.nixlore.dev> <77305.patch.5aac98852e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77305#discussion_r364951629
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gede/default.nix b/pkgs/development/tools/misc/gede/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, fetchurl, makeWrapper, python, qmake, ctags, gdb }:
> +{ stdenv, fetchurl, makeWrapper, python, qmake, ctags, gdb, wrapQtAppsHook }:
>  
>  stdenv.mkDerivation rec {

```suggestion
 mkDerivation rec {
```
