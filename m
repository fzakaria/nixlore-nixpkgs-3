From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: init at 0.1.1
Date: Wed, 30 Aug 2017 09:03:34 +0000
Message-ID: <28726.rc136011956@nixpkgs.nixlore.dev>
In-Reply-To: <28726.patch.e0b44a09b84e@nixpkgs.nixlore.dev>
References: <28726@nixpkgs.nixlore.dev> <28726.patch.e0b44a09b84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28726#discussion_r136011956
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/interception-tools.nix b/nixos/modules/services/hardware/interception-tools.nix
> @@ -0,0 +1,60 @@
> +{ config, lib, pkgs, ... }:

You also need to add this module to `nixos/modules/module-list.nix` as well.
