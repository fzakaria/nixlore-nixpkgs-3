From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview,pavucontrol-qt: use qt5.mkDerivation
Date: Sat, 27 Jul 2019 13:11:58 +0000
Message-ID: <65366.rc307964858@nixpkgs.nixlore.dev>
In-Reply-To: <65366.patch.92e3c785ce4a@nixpkgs.nixlore.dev>
References: <65366@nixpkgs.nixlore.dev> <65366.patch.92e3c785ce4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65366#discussion_r307964858
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/pavucontrol-qt/default.nix b/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchFromGitHub, cmake, pkgconfig, lxqt, libpulseaudio,
> -  pcre, qtbase, qttools, qtx11extras }:
> +  pcre, qt5, qtbase, qttools, qtx11extras }:
>  
> -stdenv.mkDerivation rec {
> +qt5.mkDerivation rec {

```suggestion
mkDerivation rec {
```
