From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.0.20180203 -> 2.0.20180222
Date: Sat, 17 Mar 2018 06:45:51 +0000
Message-ID: <37222.c373898973@nixpkgs.nixlore.dev>
In-Reply-To: <37222@nixpkgs.nixlore.dev>
References: <37222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37222#issuecomment-373898973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37222&attempt_id=0568f846-98ae-47bd-8327-21c771fa34a5)

Attempted: miniupnpd

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/wgnm8i0xivbrf969vnpjzi8vigwwrhhh-miniupnpd-2.0.20180222/sbin 
patching script interpreter paths in /nix/store/wgnm8i0xivbrf969vnpjzi8vigwwrhhh-miniupnpd-2.0.20180222
/nix/store/wgnm8i0xivbrf969vnpjzi8vigwwrhhh-miniupnpd-2.0.20180222/etc/miniupnpd/ip6tables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/wgnm8i0xivbrf969vnpjzi8vigwwrhhh-miniupnpd-2.0.20180222/etc/miniupnpd/ip6tables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/wgnm8i0xivbrf969vnpjzi8vigwwrhhh-miniupnpd-2.0.20180222/etc/miniupnpd/iptables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/wgnm8i0xivbrf969vnpjzi8vigwwrhhh-miniupnpd-2.0.20180222/etc/miniupnpd/iptables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/wgnm8i0xivbrf969vnpjzi8vigwwrhhh-miniupnpd-2.0.20180222/etc/init.d/miniupnpd: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-miniupnpd-2.0.20180222.drv-0 in /nix/store/wgnm8i0xivbrf969vnpjzi8vigwwrhhh-miniupnpd-2.0.20180222...
moving /nix/store/wgnm8i0xivbrf969vnpjzi8vigwwrhhh-miniupnpd-2.0.20180222/sbin/* to /nix/store/wgnm8i0xivbrf969vnpjzi8vigwwrhhh-miniupnpd-2.0.20180222/bin
/nix/store/wgnm8i0xivbrf969vnpjzi8vigwwrhhh-miniupnpd-2.0.20180222
```
