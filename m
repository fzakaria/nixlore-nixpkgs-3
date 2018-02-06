From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 14:03:09 +0000
Message-ID: <34645.rc166307923@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc166192918@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc166192918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166307923
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -95,7 +107,7 @@ let
>  
>            # stdenv.glibc is used by GCC build to figure out the system-level
>            # /usr/include directory.
> -          inherit (prevStage) glibc;
> +          # inherit (prevStage) glibc;

Yes! Very glad you agree.  So far doesn't seem to be used for anything worthwhile.
