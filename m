From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Thu, 16 Aug 2018 11:24:38 +0000
Message-ID: <45058.rc210560444@nixpkgs.nixlore.dev>
In-Reply-To: <45058.patch.1b11fdd0df22@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev> <45058.patch.1b11fdd0df22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#discussion_r210560444
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
> @@ -0,0 +1,31 @@
> +{ config, lib, pkgs, ... }:

This module might also add shared-mime-info to `environment.systemPackages` to be linked into environment to fix bugs like https://github.com/NixOS/nixpkgs/issues/39493
