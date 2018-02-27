From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-ust: 2.10.0 -> 2.10.1
Date: Tue, 27 Feb 2018 06:30:27 +0000
Message-ID: <35831.c368762012@nixpkgs.nixlore.dev>
In-Reply-To: <35831@nixpkgs.nixlore.dev>
References: <35831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35831#issuecomment-368762012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35831&attempt_id=0f719fd1-de9b-4d2d-a8a7-ace2bc118611)

Partial log (click to expand)
```
shrinking /nix/store/lf189bg3wyp8bbiw6kqwlvhm3yc4wdgq-lttng-ust-2.10.1/lib/liblttng-ust.so.0.0.0
shrinking /nix/store/lf189bg3wyp8bbiw6kqwlvhm3yc4wdgq-lttng-ust-2.10.1/lib/liblttng-ust-fork.so.0.0.0
shrinking /nix/store/lf189bg3wyp8bbiw6kqwlvhm3yc4wdgq-lttng-ust-2.10.1/lib/liblttng-ust-ctl.so.4.0.0
shrinking /nix/store/lf189bg3wyp8bbiw6kqwlvhm3yc4wdgq-lttng-ust-2.10.1/lib/liblttng-ust-fd.so.0.0.0
shrinking /nix/store/lf189bg3wyp8bbiw6kqwlvhm3yc4wdgq-lttng-ust-2.10.1/lib/liblttng-ust-cyg-profile-fast.so.0.0.0
gzipping man pages under /nix/store/lf189bg3wyp8bbiw6kqwlvhm3yc4wdgq-lttng-ust-2.10.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lf189bg3wyp8bbiw6kqwlvhm3yc4wdgq-lttng-ust-2.10.1/lib  /nix/store/lf189bg3wyp8bbiw6kqwlvhm3yc4wdgq-lttng-ust-2.10.1/bin 
patching script interpreter paths in /nix/store/lf189bg3wyp8bbiw6kqwlvhm3yc4wdgq-lttng-ust-2.10.1
checking for references to /tmp/nix-build-lttng-ust-2.10.1.drv-0 in /nix/store/lf189bg3wyp8bbiw6kqwlvhm3yc4wdgq-lttng-ust-2.10.1...
```
