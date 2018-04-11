From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: 1.3.0 -> 1.3.1
Date: Wed, 11 Apr 2018 00:34:39 +0000
Message-ID: <38713.c380289550@nixpkgs.nixlore.dev>
In-Reply-To: <38713@nixpkgs.nixlore.dev>
References: <38713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38713#issuecomment-380289550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38713&attempt_id=9d7ca668-8cd9-4cd8-985e-aeb58be177d6)

Attempted: librime

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zzih4gv7abs8zl1cx0w18pcx1298z2sq-librime-1.3.1
shrinking /nix/store/zzih4gv7abs8zl1cx0w18pcx1298z2sq-librime-1.3.1/bin/rime_deployer
shrinking /nix/store/zzih4gv7abs8zl1cx0w18pcx1298z2sq-librime-1.3.1/bin/rime_dict_manager
shrinking /nix/store/zzih4gv7abs8zl1cx0w18pcx1298z2sq-librime-1.3.1/lib/librime.so.1.3.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zzih4gv7abs8zl1cx0w18pcx1298z2sq-librime-1.3.1/lib  /nix/store/zzih4gv7abs8zl1cx0w18pcx1298z2sq-librime-1.3.1/bin
patching script interpreter paths in /nix/store/zzih4gv7abs8zl1cx0w18pcx1298z2sq-librime-1.3.1
checking for references to /build in /nix/store/zzih4gv7abs8zl1cx0w18pcx1298z2sq-librime-1.3.1...
/nix/store/zzih4gv7abs8zl1cx0w18pcx1298z2sq-librime-1.3.1
```
