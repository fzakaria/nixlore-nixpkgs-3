From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Thu, 05 Mar 2020 18:14:56 +0000
Message-ID: <80402.rc388472762@nixpkgs.nixlore.dev>
In-Reply-To: <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r388472762
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,81 @@
> +{ config, lib, stdenv, fetchurl, writeScript, runtimeShell, makeFontsConf,
> +  p7zip, autoPatchelfHook, desktop-file-utils, imagemagick, makeWrapper,
> +  twemoji-color-font, xorg, libsodium, libopus, libGL, zlib, qt5, alsaLib }:
> +
> +stdenv.mkDerivation rec {

```suggestion
mkDerivation rec {
```
