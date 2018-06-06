From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrencode: 4.0.0 -> 4.0.1
Date: Wed, 06 Jun 2018 05:31:02 +0000
Message-ID: <41527.c394944970@nixpkgs.nixlore.dev>
In-Reply-To: <41527@nixpkgs.nixlore.dev>
References: <41527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41527#issuecomment-394944970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41527&attempt_id=faf77ac6-941b-457f-ad93-2025ba9d3faa)

Attempted: qrencode

Partial log (click to expand)
```
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/mkdir -p '/nix/store/bpajw7qr3mn7hqad8i5l83qxxl28ng8h-qrencode-4.0.1/lib/pkgconfig'
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c -m 644 libqrencode.pc '/nix/store/bpajw7qr3mn7hqad8i5l83qxxl28ng8h-qrencode-4.0.1/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-qrencode-4.0.1.drv-0/qrencode-4.0.1'
make[1]: Leaving directory '/private/tmp/nix-build-qrencode-4.0.1.drv-0/qrencode-4.0.1'
post-installation fixup
gzipping man pages under /nix/store/bpajw7qr3mn7hqad8i5l83qxxl28ng8h-qrencode-4.0.1/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bpajw7qr3mn7hqad8i5l83qxxl28ng8h-qrencode-4.0.1/lib  /nix/store/bpajw7qr3mn7hqad8i5l83qxxl28ng8h-qrencode-4.0.1/bin
patching script interpreter paths in /nix/store/bpajw7qr3mn7hqad8i5l83qxxl28ng8h-qrencode-4.0.1
/nix/store/bpajw7qr3mn7hqad8i5l83qxxl28ng8h-qrencode-4.0.1
```
