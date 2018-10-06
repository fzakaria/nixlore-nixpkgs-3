From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [backport] Miniupnpd and bittorrent improvements (#46443)
Date: Sat, 06 Oct 2018 04:54:51 +0000
Message-ID: <47956.c427546308@nixpkgs.nixlore.dev>
In-Reply-To: <47956@nixpkgs.nixlore.dev>
References: <47956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47956#issuecomment-427546308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47956&attempt_id=b3e8e490-ceb4-4489-9f87-be47f6d9b9b6)

Attempted: miniupnpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/hs8sgmc7mixp184jmj3r98qqqq11hz12-miniupnpd-2.1
/nix/store/hs8sgmc7mixp184jmj3r98qqqq11hz12-miniupnpd-2.1/etc/init.d/miniupnpd: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/hs8sgmc7mixp184jmj3r98qqqq11hz12-miniupnpd-2.1/etc/miniupnpd/miniupnpd_functions.sh: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/hs8sgmc7mixp184jmj3r98qqqq11hz12-miniupnpd-2.1/etc/miniupnpd/ip6tables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/hs8sgmc7mixp184jmj3r98qqqq11hz12-miniupnpd-2.1/etc/miniupnpd/ip6tables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/hs8sgmc7mixp184jmj3r98qqqq11hz12-miniupnpd-2.1/etc/miniupnpd/iptables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/hs8sgmc7mixp184jmj3r98qqqq11hz12-miniupnpd-2.1/etc/miniupnpd/iptables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hs8sgmc7mixp184jmj3r98qqqq11hz12-miniupnpd-2.1...
moving /nix/store/hs8sgmc7mixp184jmj3r98qqqq11hz12-miniupnpd-2.1/sbin/* to /nix/store/hs8sgmc7mixp184jmj3r98qqqq11hz12-miniupnpd-2.1/bin
/nix/store/hs8sgmc7mixp184jmj3r98qqqq11hz12-miniupnpd-2.1
```
