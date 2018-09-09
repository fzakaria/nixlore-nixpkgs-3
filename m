From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Sun, 09 Sep 2018 12:58:20 +0000
Message-ID: <45950.rc216156780@nixpkgs.nixlore.dev>
In-Reply-To: <45950.rc216152487@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev> <45950.rc216152487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#discussion_r216156780
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -1,10 +1,10 @@
> -{ buildPythonPackage, fetchurl, stdenv, meson, ninja, pkgconfig, python, pygobject3
> +{ buildPythonPackage, fetchurl, stdenv, meson, ninja, pkgconfig, python, python3, pygobject3

Yes, it does.
