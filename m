From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] nextcloud-client: 2.3.3 -> 2.5.1
Date: Sun, 16 Dec 2018 12:37:51 +0000
Message-ID: <52355.rc241978890@nixpkgs.nixlore.dev>
In-Reply-To: <52355.rc241978408@nixpkgs.nixlore.dev>
References: <52355@nixpkgs.nixlore.dev> <52355.rc241978408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52355#discussion_r241978890
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -1,54 +1,45 @@
>  { stdenv, fetchgit, cmake, pkgconfig, qtbase, qtwebkit, qtkeychain, qttools, sqlite
> -, inotify-tools, withGnomeKeyring ? false, makeWrapper, libgnome-keyring }:
> +, inotify-tools, makeWrapper, libgnome-keyring, openssl_1_1, pcre, qtwebengine

Whoops, forgot to push these changes
