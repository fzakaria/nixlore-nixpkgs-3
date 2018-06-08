From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndpi: 1.8 -> 2.2
Date: Fri, 08 Jun 2018 10:03:15 +0000
Message-ID: <41667.c395714432@nixpkgs.nixlore.dev>
In-Reply-To: <41667@nixpkgs.nixlore.dev>
References: <41667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41667#issuecomment-395714432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41667&attempt_id=e8de254c-58de-4457-a2b2-2396a334210d)

Attempted: ndpi

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/mkdir -p '/nix/store/hgvzw7kccdyhaqgbvd0426cwmxgsjgbw-ndpi-2.2/lib/pkgconfig'
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c -m 644 libndpi.pc '/nix/store/hgvzw7kccdyhaqgbvd0426cwmxgsjgbw-ndpi-2.2/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-ndpi-2.2.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-ndpi-2.2.drv-0/source'
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hgvzw7kccdyhaqgbvd0426cwmxgsjgbw-ndpi-2.2/lib  /nix/store/hgvzw7kccdyhaqgbvd0426cwmxgsjgbw-ndpi-2.2/bin
patching script interpreter paths in /nix/store/hgvzw7kccdyhaqgbvd0426cwmxgsjgbw-ndpi-2.2
/nix/store/hgvzw7kccdyhaqgbvd0426cwmxgsjgbw-ndpi-2.2
```
