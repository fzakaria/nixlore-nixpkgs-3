From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/rtorrent: add rtorrent tmux service (user and system)
Date: Fri, 27 Oct 2017 06:39:49 +0000
Message-ID: <30850.rc147332360@nixpkgs.nixlore.dev>
In-Reply-To: <30850.patch.11e4b5b378e1@nixpkgs.nixlore.dev>
References: <30850@nixpkgs.nixlore.dev> <30850.patch.11e4b5b378e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30850#discussion_r147332360
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -0,0 +1,161 @@
> [...]
> +      '';
> +    };
> +    install = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to install a user service for rtorrent (via tmux).
> +        The service must be manually started for each user with

Duplicate text.
