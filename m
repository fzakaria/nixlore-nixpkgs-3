From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] merge master into staging
Date: Sat, 10 Mar 2018 21:56:14 +0000
Message-ID: <36756.c372070317@nixpkgs.nixlore.dev>
In-Reply-To: <36756@nixpkgs.nixlore.dev>
References: <36756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36756#issuecomment-372070317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36756&attempt_id=9c5f7e8c-dfb3-4970-afc8-e63780311d6a)

Partial log (click to expand)
```
gzipping man pages under /nix/store/xixyabhd06g78yxw0jxp9hsg6h88jry2-gtk+3-3.22.28-dev/share/man/
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xixyabhd06g78yxw0jxp9hsg6h88jry2-gtk+3-3.22.28-dev/lib  /nix/store/xixyabhd06g78yxw0jxp9hsg6h88jry2-gtk+3-3.22.28-dev/bin
patching script interpreter paths in /nix/store/xixyabhd06g78yxw0jxp9hsg6h88jry2-gtk+3-3.22.28-dev
checking for references to /build in /nix/store/xixyabhd06g78yxw0jxp9hsg6h88jry2-gtk+3-3.22.28-dev...
/nix/store/6i8vby3isp29dg4kr0dvizkia1ynwf3w-systemd-237
/nix/store/4b561rwsn4rjp2j0mazszldj7a1w9lp3-epoxy-1.5.0
/nix/store/9bcla3zsicha9aaflb968zrqx78mrc2n-gtk+3-3.22.28
/nix/store/d92cz4pwcr2igz9lrd4kbqahfsyxc6j4-python3.6-asgiref-2.2.0
/nix/store/j5zqn3apnhc5gq1bgmsc08gmzjcaisxl-python3.6-daphne-2.1.0
```
