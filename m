From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Wed, 01 Aug 2018 18:40:58 +0000
Message-ID: <44186.rc206989392@nixpkgs.nixlore.dev>
In-Reply-To: <44186.rc205962424@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev> <44186.rc205962424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#discussion_r206989392
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
> @@ -36,22 +37,22 @@ let
> [...]
>      esac
>      shift
>  done
>    '';
>  
>    xcrun = writeText "xcrun" ''
> -#!/usr/bin/env sh
> +#!${bash}/bin/sh

Thanks! Can change to that.
