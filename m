From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Miniupnpd and bittorrent improvements
Date: Sat, 15 Sep 2018 20:55:38 +0000
Message-ID: <46443.rc217895253@nixpkgs.nixlore.dev>
In-Reply-To: <46443.patch.d3eff01076da@nixpkgs.nixlore.dev>
References: <46443@nixpkgs.nixlore.dev> <46443.patch.d3eff01076da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46443#discussion_r217895253
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/miniupnpd.nix b/nixos/modules/services/networking/miniupnpd.nix
> @@ -59,30 +59,12 @@ in
>    config = mkIf cfg.enable {
>      # from miniupnpd/netfilter/iptables_init.sh

You can probably remove this comment (and the other one below).

Great work btw! :+1:
