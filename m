From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Thu, 17 Oct 2019 09:43:57 +0000
Message-ID: <70352.rc335909455@nixpkgs.nixlore.dev>
In-Reply-To: <70352.patch.29ac2262253c@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev> <70352.patch.29ac2262253c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#discussion_r335909455
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -1,5 +1,5 @@
> -{ stdenv, lib, fetchFromGitHub, fetchpatch, pkgconfig, intltool, gperf, libcap, kmod
> -, xz, pam, acl, libuuid, m4, utillinux, libffi
> +{ stdenv, lib, fetchFromGitHub, fetchpatch, pkgconfig, intltool, gperf, libcap
> +, curl, dbus, kmod, gnupg, gnutar, xz, pam, acl, libuuid, m4, utillinux, libffi

`dbus` doesn't seem to be referenced anywhere in the derivation.
