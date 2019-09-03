From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libmypaint:_1.3.0_=E2=86=92_1.4.0?=
Date: Tue, 03 Sep 2019 02:32:19 +0000
Message-ID: <67929.rc320072341@nixpkgs.nixlore.dev>
In-Reply-To: <67929.patch.30853a61f58b@nixpkgs.nixlore.dev>
References: <67929@nixpkgs.nixlore.dev> <67929.patch.30853a61f58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67929#discussion_r320072341
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmypaint/default.nix b/pkgs/development/libraries/libmypaint/default.nix
> @@ -1,31 +1,44 @@
> [...]
> -let
> -  version = "1.3.0";
> -in stdenv.mkDerivation rec {
> +{ stdenv
> +, autoconf
> +, automake
> +, fetchFromGitHub
> +, fetchpatch

```suggestion
```
