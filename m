From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddccontrol: 0.4.2 -> 0.4.4
Date: Tue, 18 Sep 2018 22:03:19 +0000
Message-ID: <46868.c422572481@nixpkgs.nixlore.dev>
In-Reply-To: <46868@nixpkgs.nixlore.dev>
References: <46868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46868#issuecomment-422572481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46868&attempt_id=e0f91e56-4867-4fb0-8509-de5cb1983fb1)

Attempted: ddccontrol

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4
shrinking /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/libexec/ddccontrol/ddcpci
shrinking /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/bin/gddccontrol
shrinking /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/bin/ddccontrol
shrinking /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/lib/libddccontrol.so.0.0.0
gzipping man pages under /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/lib  /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/libexec  /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4/bin
patching script interpreter paths in /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4
checking for references to /build in /nix/store/lrli29lg7z3h620gnfq1l0m0q53awyfy-ddccontrol-0.4.4...
```
