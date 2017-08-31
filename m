From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: init at 0.1.1
Date: Thu, 31 Aug 2017 01:49:33 +0000
Message-ID: <28726.rc136230137@nixpkgs.nixlore.dev>
In-Reply-To: <28726.rc136011956@nixpkgs.nixlore.dev>
References: <28726@nixpkgs.nixlore.dev> <28726.rc136011956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28726#discussion_r136230137
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/interception-tools.nix b/nixos/modules/services/hardware/interception-tools.nix
> @@ -0,0 +1,60 @@
> +{ config, lib, pkgs, ... }:

As in, I did test the service, just not from under nixpkgs, but from importing it in `configuration.nix`.
