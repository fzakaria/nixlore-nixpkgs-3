From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Wed, 06 Nov 2019 09:33:16 +0000
Message-ID: <71328.rc342994093@nixpkgs.nixlore.dev>
In-Reply-To: <71328.rc336430950@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.rc336430950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r342994093
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-namespaces.nix b/nixos/modules/tasks/network-namespaces.nix
> @@ -0,0 +1,44 @@
> +{ config, lib, pkgs, ... }:

Maybe it should be moved to `tasks/network-interfaces-systemd.nix`, since it's systemd-based.
