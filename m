From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add cmakeFlags for auto-type and yubikey
Date: Mon, 17 Jul 2017 19:22:22 +0000
Message-ID: <27321.rc127800387@nixpkgs.nixlore.dev>
In-Reply-To: <27321.rc127387380@nixpkgs.nixlore.dev>
References: <27321@nixpkgs.nixlore.dev> <27321.rc127387380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27321#discussion_r127800387
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -1,5 +1,5 @@
>  { stdenv, fetchFromGitHub, fetchpatch,
> -  cmake, libgcrypt, zlib, libmicrohttpd, libXtst, qtbase, qttools, libgpgerror, glibcLocales
> +  cmake, libgcrypt, zlib, libmicrohttpd, libXtst, qtbase, qttools, libgpgerror, glibcLocales, libyubikey, libxi, libxtst, qtx11extras

the os x failure was unrelated, keepassx-community is not targeted at this platform.
