From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.6.8 -> 1.7.990
Date: Wed, 21 Mar 2018 01:48:46 +0000
Message-ID: <37514.c374813583@nixpkgs.nixlore.dev>
In-Reply-To: <37514@nixpkgs.nixlore.dev>
References: <37514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37514#issuecomment-374813583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37514&attempt_id=46c5efe5-789b-4a8c-ba06-eb203c902c78)

Attempted: modemmanager

Partial log (click to expand)
```
shrinking /nix/store/fhdp2fqwskd6lapfh48jx2i0cl2kigia-ModemManager-1.7.990/lib/ModemManager/libmm-plugin-ericsson-mbm.so
shrinking /nix/store/fhdp2fqwskd6lapfh48jx2i0cl2kigia-ModemManager-1.7.990/lib/ModemManager/libmm-plugin-telit.so
shrinking /nix/store/fhdp2fqwskd6lapfh48jx2i0cl2kigia-ModemManager-1.7.990/lib/ModemManager/libmm-plugin-haier.so
shrinking /nix/store/fhdp2fqwskd6lapfh48jx2i0cl2kigia-ModemManager-1.7.990/sbin/ModemManager
gzipping man pages under /nix/store/fhdp2fqwskd6lapfh48jx2i0cl2kigia-ModemManager-1.7.990/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fhdp2fqwskd6lapfh48jx2i0cl2kigia-ModemManager-1.7.990/lib  /nix/store/fhdp2fqwskd6lapfh48jx2i0cl2kigia-ModemManager-1.7.990/bin  /nix/store/fhdp2fqwskd6lapfh48jx2i0cl2kigia-ModemManager-1.7.990/sbin
patching script interpreter paths in /nix/store/fhdp2fqwskd6lapfh48jx2i0cl2kigia-ModemManager-1.7.990
checking for references to /tmp/nix-build-ModemManager-1.7.990.drv-0 in /nix/store/fhdp2fqwskd6lapfh48jx2i0cl2kigia-ModemManager-1.7.990...
moving /nix/store/fhdp2fqwskd6lapfh48jx2i0cl2kigia-ModemManager-1.7.990/sbin/* to /nix/store/fhdp2fqwskd6lapfh48jx2i0cl2kigia-ModemManager-1.7.990/bin
```
