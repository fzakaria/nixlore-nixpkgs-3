From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddccontrol: 0.4.2 -> 0.4.4
Date: Wed, 19 Sep 2018 07:24:02 +0000
Message-ID: <46868.c422687579@nixpkgs.nixlore.dev>
In-Reply-To: <46868@nixpkgs.nixlore.dev>
References: <46868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46868#issuecomment-422687579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46868&attempt_id=a5088aa6-6bcb-4e3e-9099-b19088ff62d7)

Attempted: ddccontrol

Partial log (click to expand)
```
shrinking /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/lib/libddccontrol.so.0.0.0
shrinking /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/libexec/ddccontrol/ddcpci
shrinking /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/bin/ddccontrol
shrinking /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/bin/gddccontrol
gzipping man pages under /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/lib  /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/libexec  /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/bin
patching script interpreter paths in /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4
checking for references to /build in /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4...
/nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4
```
