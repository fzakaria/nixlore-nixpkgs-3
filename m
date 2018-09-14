From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spl/zfs: 0.7.10 -> 0.7.11
Date: Fri, 14 Sep 2018 23:07:34 +0000
Message-ID: <46676.c421506682@nixpkgs.nixlore.dev>
In-Reply-To: <46676@nixpkgs.nixlore.dev>
References: <46676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46676#issuecomment-421506682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46676&attempt_id=0da1b73e-8c41-4124-86d6-c45031f2ce47)

Attempted: linuxPackages.spl

Partial log (click to expand)
```
 /nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29/bin/install -c -m 644 spl.release spl_config.h module/Module.symvers '/nix/store/jkv9p44060v5raipjl91xmjlkjcfiqbb-spl-0.7.11-4.14.69/libexec/spl/4.14.69'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jkv9p44060v5raipjl91xmjlkjcfiqbb-spl-0.7.11-4.14.69
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jkv9p44060v5raipjl91xmjlkjcfiqbb-spl-0.7.11-4.14.69/lib  /nix/store/jkv9p44060v5raipjl91xmjlkjcfiqbb-spl-0.7.11-4.14.69/libexec
patching script interpreter paths in /nix/store/jkv9p44060v5raipjl91xmjlkjcfiqbb-spl-0.7.11-4.14.69
checking for references to /build in /nix/store/jkv9p44060v5raipjl91xmjlkjcfiqbb-spl-0.7.11-4.14.69...
/nix/store/jkv9p44060v5raipjl91xmjlkjcfiqbb-spl-0.7.11-4.14.69
```
