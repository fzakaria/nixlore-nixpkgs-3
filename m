From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[wip]_wafHook:_don=E2=80=99t_depend_directly_on?= =?utf-8?q?_python?=
Date: Mon, 23 Sep 2019 18:24:21 +0000
Message-ID: <69310.rc327262153@nixpkgs.nixlore.dev>
In-Reply-To: <69310.patch.2adb73a20144@nixpkgs.nixlore.dev>
References: <69310@nixpkgs.nixlore.dev> <69310.patch.2adb73a20144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69310#discussion_r327262153
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/wafHook/default.nix b/pkgs/development/tools/build-managers/wafHook/default.nix
> @@ -1,9 +1,9 @@
> -{ lib, stdenv, pkgs, python, makeSetupHook, waf }:
> +{ lib, stdenv, pkgs, python3, makeSetupHook, waf }:

Should this go to the `callPackage`?
