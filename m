From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Wed, 22 Aug 2018 14:04:28 +0000
Message-ID: <45392.rc211966525@nixpkgs.nixlore.dev>
In-Reply-To: <45392.rc211806802@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev> <45392.rc211806802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#discussion_r211966525
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -46,11 +46,26 @@ let
>        "bond" "bridge" "dummy" "gre" "gretap" "ip6gre" "ip6tnl" "ip6gretap" "ipip"
>        "ipvlan" "macvlan" "macvtap" "sit" "tap" "tun" "veth" "vlan" "vti" "vti6"
>        "vxlan" "geneve" "vrf" "vcan" "vxcan" "wireguard" "netdevsim"
> +      "wireguard"

I've missed that. Thanks for pointing this out.
