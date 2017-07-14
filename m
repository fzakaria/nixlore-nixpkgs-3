From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add cmakeFlags for auto-type and yubikey
Date: Fri, 14 Jul 2017 06:38:58 +0000
Message-ID: <27321.rc127393888@nixpkgs.nixlore.dev>
In-Reply-To: <27321.rc127387380@nixpkgs.nixlore.dev>
References: <27321@nixpkgs.nixlore.dev> <27321.rc127387380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27321#discussion_r127393888
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -1,5 +1,5 @@
>  { stdenv, fetchFromGitHub, fetchpatch,
> -  cmake, libgcrypt, zlib, libmicrohttpd, libXtst, qtbase, qttools, libgpgerror, glibcLocales
> +  cmake, libgcrypt, zlib, libmicrohttpd, libXtst, qtbase, qttools, libgpgerror, glibcLocales, libyubikey, libxi, libxtst, qtx11extras

Hi @Mic92, thanks for your patience with me.  Finally got the LInux build building, but looks like there's some problems with the Mac build, any ideas?
