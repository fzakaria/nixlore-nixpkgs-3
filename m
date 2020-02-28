From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatterino2: unstable-2019-05-11 -> 2.1.7
Date: Fri, 28 Feb 2020 20:02:17 +0000
Message-ID: <79073.rc385896681@nixpkgs.nixlore.dev>
In-Reply-To: <79073.patch.0969cb845fbf@nixpkgs.nixlore.dev>
References: <79073@nixpkgs.nixlore.dev> <79073.patch.0969cb845fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79073#discussion_r385896681
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -1,25 +1,33 @@
> [...]
> +{ mkDerivation, stdenv, lib, pkgconfig, fetchFromGitHub, qtbase, qtsvg, qtmultimedia, qmake, boost, openssl, wrapQtAppsHook }:
>  
>  mkDerivation rec {
>    pname = "chatterino2";
> -  version = "unstable-2019-05-11";
> +  version = "2.1.7";
>    src = fetchFromGitHub {
>      owner = "fourtf";

```suggestion
    owner = "Chatterino";
```
