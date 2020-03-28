From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Sat, 28 Mar 2020 10:10:30 +0000
Message-ID: <83287.rc399644847@nixpkgs.nixlore.dev>
In-Reply-To: <83287.rc397464399@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.rc397464399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r399644847
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -0,0 +1,208 @@
> [...]
> +      type = types.str;
> +      default = "/run/rtorrent/rpc.sock";
> +      description = ''
> +        RPC socket path.
> +      '';
> +    };
> +
> +    extraConfig = mkOption {

Perfect, feel free to suggest a clearer description for `configText`.
