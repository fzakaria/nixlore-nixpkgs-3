From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: fix rpath for native modules
Date: Sat, 22 Dec 2018 03:44:13 +0000
Message-ID: <52419.rc243724799@nixpkgs.nixlore.dev>
In-Reply-To: <52419.patch.351306304935@nixpkgs.nixlore.dev>
References: <52419@nixpkgs.nixlore.dev> <52419.patch.351306304935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52419#discussion_r243724799
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, lib, fetchurl, unzip, atomEnv, makeDesktopItem,
> -  gtk2, wrapGAppsHook, libXScrnSaver, libxkbfile, libsecret,
> +  gtk2, at_spi2_atk, wrapGAppsHook, libXScrnSaver, libxkbfile, libsecret,

`at_spi2_atk` is an alias, please use `at-spi2-atk`
