From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WireGuard: Make tools available on other platforms
Date: Sat, 19 May 2018 21:52:07 +0000
Message-ID: <40744.c390435096@nixpkgs.nixlore.dev>
In-Reply-To: <40744@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744#issuecomment-390435096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40744&attempt_id=5bf56d76-45f6-438a-bf6c-331bcab69fd7)

Attempted: linuxPackages_testing_bcachefs.wireguard, linuxPackages_4_16.wireguard, linuxPackages_4_14.wireguard, linuxPackages.wireguard, linuxPackages_hardened.wireguard, linuxPackages_4_9.wireguard, linuxPackages_copperhead_stable.wireguard, linuxPackages_latest_hardened.wireguard, linuxPackages_4_4.wireguard, linuxPackages_copperhead_lts.wireguard, linuxPackages_samus_4_12.wireguard, wireguard-tools, linuxPackages_samus_latest.wireguard, linuxPackages_xen_dom0_hardened.wireguard, linuxPackages_latest_xen_dom0.wireguard, linuxPackages_xen_dom0.wireguard, linuxPackages_latest.wireguard, linuxPackages_latest_xen_dom0_hardened.wireguard

Partial log (click to expand)
```
/nix/store/19sna6daxi0s1wybrqahyi1yx65cxhmb-wireguard-0.0.20180514
/nix/store/lnazdsxknpzckqlyps2n9rpx5fb1jljy-wireguard-0.0.20180514
/nix/store/2xkv1i1frblkjpddprkshwdyp7gq6gl0-wireguard-0.0.20180514
/nix/store/hr8lhdhmnz232dzls0x0w0v1agz7jab4-wireguard-tools-0.0.20180514
/nix/store/2xkv1i1frblkjpddprkshwdyp7gq6gl0-wireguard-0.0.20180514
/nix/store/qvp2g9dxxhiacdkb8lvy40fjzc78nx75-wireguard-0.0.20180514
/nix/store/w6ccc9brjkg749zhyqs3vphb0m3i1pvh-wireguard-0.0.20180514
/nix/store/hz8fawzsr03raipcvcripj4m46y40dgc-wireguard-0.0.20180514
/nix/store/x5kb4ap9ipii5sfq6c5b9dy59axlxi4h-wireguard-0.0.20180514
/nix/store/28bydihkxvdhb3v744nimmps1zqnkmdw-wireguard-0.0.20180514
```
