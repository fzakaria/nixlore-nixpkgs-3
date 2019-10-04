From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland_1_9: remove
Date: Fri, 04 Oct 2019 00:09:38 +0000
Message-ID: <70358.rc331301408@nixpkgs.nixlore.dev>
In-Reply-To: <70358.rc331300476@nixpkgs.nixlore.dev>
References: <70358@nixpkgs.nixlore.dev> <70358.rc331300476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70358#discussion_r331301408
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -72,15 +72,6 @@ in
> [...]
> -          # We keep the "broken" behaviour of applying this to all interfaces.
> -          # In general we want to get rid of this workaround but there hasn't
> -          # been any work on that.
> -          # See the following issues for details:
> -          # - https://github.com/NixOS/nixpkgs/issues/18962
> -          # - https://github.com/NixOS/nixpkgs/issues/61629
> -          matchConfig = mkDefault { Name = "*"; };
> -        };

Fixed, thanks
