From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180809 -> 0.0.20180904
Date: Wed, 05 Sep 2018 12:09:19 +0000
Message-ID: <46093.c418707033@nixpkgs.nixlore.dev>
In-Reply-To: <46093@nixpkgs.nixlore.dev>
References: <46093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46093#issuecomment-418707033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46093&attempt_id=9d53fcc8-db5d-4ae9-a97c-d939abf01ecd)

Attempted: wireguard-tools

The following builds were skipped because they don't evaluate on x86_64-darwin: linuxPackages-libre.wireguard, linuxPackages.wireguard, linuxPackages_4_14.wireguard, linuxPackages_4_17.wireguard, linuxPackages_4_18.wireguard, linuxPackages_4_4.wireguard, linuxPackages_4_9.wireguard, linuxPackages_hardened.wireguard, linuxPackages_latest-libre.wireguard, linuxPackages_latest.wireguard, linuxPackages_latest_hardened.wireguard, linuxPackages_latest_xen_dom0.wireguard, linuxPackages_latest_xen_dom0_hardened.wireguard, linuxPackages_samus_4_12.wireguard, linuxPackages_samus_latest.wireguard, linuxPackages_testing_bcachefs.wireguard, linuxPackages_xen_dom0.wireguard, linuxPackages_xen_dom0_hardened.wireguard

Partial log (click to expand)
```
install: creating directory '/nix/store/15h3lswx0j024icl8p5h34y4z6jfmvlv-wireguard-tools-0.0.20180904//lib/systemd'
install: creating directory '/nix/store/15h3lswx0j024icl8p5h34y4z6jfmvlv-wireguard-tools-0.0.20180904//lib/systemd/system'
'systemd/wg-quick@.service' -> '/nix/store/15h3lswx0j024icl8p5h34y4z6jfmvlv-wireguard-tools-0.0.20180904//lib/systemd/system/wg-quick@.service'
post-installation fixup
gzipping man pages under /nix/store/15h3lswx0j024icl8p5h34y4z6jfmvlv-wireguard-tools-0.0.20180904/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/15h3lswx0j024icl8p5h34y4z6jfmvlv-wireguard-tools-0.0.20180904/lib  /nix/store/15h3lswx0j024icl8p5h34y4z6jfmvlv-wireguard-tools-0.0.20180904/bin
patching script interpreter paths in /nix/store/15h3lswx0j024icl8p5h34y4z6jfmvlv-wireguard-tools-0.0.20180904
/nix/store/15h3lswx0j024icl8p5h34y4z6jfmvlv-wireguard-tools-0.0.20180904/bin/wg-quick: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/15h3lswx0j024icl8p5h34y4z6jfmvlv-wireguard-tools-0.0.20180904
```
