From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paxctl: Fix darwin and cross and use for linux cross for 18.09
Date: Wed, 26 Sep 2018 18:14:25 +0000
Message-ID: <47399.c424817469@nixpkgs.nixlore.dev>
In-Reply-To: <47399@nixpkgs.nixlore.dev>
References: <47399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47399#issuecomment-424817469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47399&attempt_id=86e5cf23-6a08-47eb-ab53-d4bd96f8b1cc)

Attempted: paxctl

Partial log (click to expand)
```
install flags: SHELL=/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash DESTDIR=\$\(out\) MANDIR=share/man/man1 install
install -D  --mode a=rx paxctl /nix/store/a4hsfg96bh7pnkwschcv7r1f8h54iyak-paxctl-0.9/sbin/paxctl
install -D  --mode a=r paxctl.1 /nix/store/a4hsfg96bh7pnkwschcv7r1f8h54iyak-paxctl-0.9/share/man/man1/paxctl.1
post-installation fixup
gzipping man pages under /nix/store/a4hsfg96bh7pnkwschcv7r1f8h54iyak-paxctl-0.9/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a4hsfg96bh7pnkwschcv7r1f8h54iyak-paxctl-0.9/sbin
patching script interpreter paths in /nix/store/a4hsfg96bh7pnkwschcv7r1f8h54iyak-paxctl-0.9
moving /nix/store/a4hsfg96bh7pnkwschcv7r1f8h54iyak-paxctl-0.9/sbin/* to /nix/store/a4hsfg96bh7pnkwschcv7r1f8h54iyak-paxctl-0.9/bin
/nix/store/a4hsfg96bh7pnkwschcv7r1f8h54iyak-paxctl-0.9
```
