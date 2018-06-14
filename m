From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrencode: 4.0.1 -> 4.0.2
Date: Thu, 14 Jun 2018 06:27:37 +0000
Message-ID: <41969.c397185568@nixpkgs.nixlore.dev>
In-Reply-To: <41969@nixpkgs.nixlore.dev>
References: <41969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41969#issuecomment-397185568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41969&attempt_id=7fd5b9a6-5bc8-42b0-8725-50a75e8f03f5)

Attempted: qrencode

Partial log (click to expand)
```
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/mkdir -p '/nix/store/lb0rdhl3sg7iaw547hl1r27np2mq33q4-qrencode-4.0.2/lib/pkgconfig'
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c -m 644 libqrencode.pc '/nix/store/lb0rdhl3sg7iaw547hl1r27np2mq33q4-qrencode-4.0.2/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-qrencode-4.0.2.drv-0/qrencode-4.0.2'
make[1]: Leaving directory '/private/tmp/nix-build-qrencode-4.0.2.drv-0/qrencode-4.0.2'
post-installation fixup
gzipping man pages under /nix/store/lb0rdhl3sg7iaw547hl1r27np2mq33q4-qrencode-4.0.2/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lb0rdhl3sg7iaw547hl1r27np2mq33q4-qrencode-4.0.2/lib  /nix/store/lb0rdhl3sg7iaw547hl1r27np2mq33q4-qrencode-4.0.2/bin
patching script interpreter paths in /nix/store/lb0rdhl3sg7iaw547hl1r27np2mq33q4-qrencode-4.0.2
/nix/store/lb0rdhl3sg7iaw547hl1r27np2mq33q4-qrencode-4.0.2
```
