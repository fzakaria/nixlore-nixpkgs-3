From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhash: 1.3.3 -> 2018-02-05
Date: Fri, 09 Feb 2018 17:02:06 +0000
Message-ID: <34627.c364493772@nixpkgs.nixlore.dev>
In-Reply-To: <34627@nixpkgs.nixlore.dev>
References: <34627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34627#issuecomment-364493772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34627&attempt_id=35fcd604-0989-4330-8b98-e1ec9c01629e)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1ljfm654s7klvbkmag392jz10yi1lnwh-rhash-2018-02-05
shrinking /nix/store/1ljfm654s7klvbkmag392jz10yi1lnwh-rhash-2018-02-05/lib/librhash.so.0
shrinking /nix/store/1ljfm654s7klvbkmag392jz10yi1lnwh-rhash-2018-02-05/bin/rhash
gzipping man pages under /nix/store/1ljfm654s7klvbkmag392jz10yi1lnwh-rhash-2018-02-05/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ljfm654s7klvbkmag392jz10yi1lnwh-rhash-2018-02-05/lib  /nix/store/1ljfm654s7klvbkmag392jz10yi1lnwh-rhash-2018-02-05/bin
patching script interpreter paths in /nix/store/1ljfm654s7klvbkmag392jz10yi1lnwh-rhash-2018-02-05
checking for references to /build in /nix/store/1ljfm654s7klvbkmag392jz10yi1lnwh-rhash-2018-02-05...
/nix/store/1ljfm654s7klvbkmag392jz10yi1lnwh-rhash-2018-02-05
```
