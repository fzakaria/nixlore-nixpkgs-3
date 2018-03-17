From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.0.20180203 -> 2.0.20180222
Date: Sat, 17 Mar 2018 06:46:12 +0000
Message-ID: <37222.c373898986@nixpkgs.nixlore.dev>
In-Reply-To: <37222@nixpkgs.nixlore.dev>
References: <37222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37222#issuecomment-373898986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37222&attempt_id=2ad06c8a-fa4f-42ea-8762-b3a58d32cf31)

Attempted: miniupnpd

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/kxfvih23xgpvjyzw9jgx7b75wx5vpfi7-miniupnpd-2.0.20180222/sbin
patching script interpreter paths in /nix/store/kxfvih23xgpvjyzw9jgx7b75wx5vpfi7-miniupnpd-2.0.20180222
/nix/store/kxfvih23xgpvjyzw9jgx7b75wx5vpfi7-miniupnpd-2.0.20180222/etc/init.d/miniupnpd: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/kxfvih23xgpvjyzw9jgx7b75wx5vpfi7-miniupnpd-2.0.20180222/etc/miniupnpd/ip6tables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/kxfvih23xgpvjyzw9jgx7b75wx5vpfi7-miniupnpd-2.0.20180222/etc/miniupnpd/ip6tables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/kxfvih23xgpvjyzw9jgx7b75wx5vpfi7-miniupnpd-2.0.20180222/etc/miniupnpd/iptables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/kxfvih23xgpvjyzw9jgx7b75wx5vpfi7-miniupnpd-2.0.20180222/etc/miniupnpd/iptables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/kxfvih23xgpvjyzw9jgx7b75wx5vpfi7-miniupnpd-2.0.20180222...
moving /nix/store/kxfvih23xgpvjyzw9jgx7b75wx5vpfi7-miniupnpd-2.0.20180222/sbin/* to /nix/store/kxfvih23xgpvjyzw9jgx7b75wx5vpfi7-miniupnpd-2.0.20180222/bin
/nix/store/kxfvih23xgpvjyzw9jgx7b75wx5vpfi7-miniupnpd-2.0.20180222
```
