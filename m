From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.32 -> 2.32.1
Date: Tue, 17 Jul 2018 01:45:15 +0000
Message-ID: <43646.c405432787@nixpkgs.nixlore.dev>
In-Reply-To: <43646@nixpkgs.nixlore.dev>
References: <43646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43646#issuecomment-405432787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43646&attempt_id=3fdf0326-0a8f-4565-9050-88992bb2ad11)

Attempted: utillinux

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/dxxdqfr7r420ib47npzb1yiwwdac0rhj-Toolchains/XcodeDefault.xctoolchain/usr/bin/strip
stripping (with command strip and flags -S) in /nix/store/n4ygbspqyxm1xm51wvwgkskf9n2czvgp-text_cmds-osx-10.11.6/bin
patching script interpreter paths in /nix/store/n4ygbspqyxm1xm51wvwgkskf9n2czvgp-text_cmds-osx-10.11.6
building '/nix/store/3lxy08a5g8z9fi42m0dr7hjy89wk2hdd-umount-1003.1-2008.drv'...
building '/nix/store/9zxp88030w0sc3ag8xh814glppssw77z-col-1003.1-2008.drv'...
building '/nix/store/2av215lq6zfv3s0q2swvigx8zfjw0zsg-whereis-1003.1-2008.drv'...
building '/nix/store/wvpxp1qw7qhshr7gsa2fba83961a990i-write-1003.1-2008.drv'...
building '/nix/store/lf43g51cn0b1ma59y3a5y83wb1f3xqvx-utillinux-1003.1-2008.drv'...
created 12 symlinks in user environment
```
