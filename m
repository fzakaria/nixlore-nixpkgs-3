From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Thu, 16 Aug 2018 13:12:07 +0000
Message-ID: <45058.rc210588982@nixpkgs.nixlore.dev>
In-Reply-To: <45058.rc210560444@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev> <45058.rc210560444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#discussion_r210588982
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
> @@ -0,0 +1,31 @@
> +{ config, lib, pkgs, ... }:

Aha, good catch. I had thought I could get away with removing them since the use of the binary is now encoded here, but it seems like it also has data to install.
