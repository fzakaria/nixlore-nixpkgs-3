From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode,vscode-insiders: fix insiders build
Date: Sat, 10 Aug 2019 12:28:05 +0000
Message-ID: <49716.rc312701347@nixpkgs.nixlore.dev>
In-Reply-To: <49716.rc312696456@nixpkgs.nixlore.dev>
References: <49716@nixpkgs.nixlore.dev> <49716.rc312696456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49716#discussion_r312701347
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -1,9 +1,9 @@
>  { stdenv, lib, fetchurl, unzip, atomEnv, makeDesktopItem,
> -  gtk2, wrapGAppsHook, libXScrnSaver, libxkbfile, libsecret }:
> +  gtk2, wrapGAppsHook, libXScrnSaver, libxkbfile, libsecret,
> +  isInsiders ? false }:

Ah, I see, I'll do the same, thanks!
