From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskrsync: init at 20170927
Date: Tue, 06 Feb 2018 21:20:06 +0000
Message-ID: <33237.c363568148@nixpkgs.nixlore.dev>
In-Reply-To: <33237@nixpkgs.nixlore.dev>
References: <33237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33237#issuecomment-363568148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33237&attempt_id=5eb679da-eaed-46a6-a5a2-f19f6372f315)

Partial log (click to expand)
```
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qksl7nfpci8cz41kr2lld47lj320j0z4-diskrsync-unstable-2018-02-03-bin/bin
patching script interpreter paths in /nix/store/qksl7nfpci8cz41kr2lld47lj320j0z4-diskrsync-unstable-2018-02-03-bin
checking for references to /build in /nix/store/qksl7nfpci8cz41kr2lld47lj320j0z4-diskrsync-unstable-2018-02-03-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/f2zk3k1n1q0plkan9p9lgjbbia03n74j-diskrsync-unstable-2018-02-03
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/f2zk3k1n1q0plkan9p9lgjbbia03n74j-diskrsync-unstable-2018-02-03
checking for references to /build in /nix/store/f2zk3k1n1q0plkan9p9lgjbbia03n74j-diskrsync-unstable-2018-02-03...
/nix/store/qksl7nfpci8cz41kr2lld47lj320j0z4-diskrsync-unstable-2018-02-03-bin
```
