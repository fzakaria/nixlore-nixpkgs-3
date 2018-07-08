From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xkeyboardconfig: 2.23.1 -> 2.24, Fixes issue with polish symbols syntax
Date: Sun, 08 Jul 2018 21:36:58 +0000
Message-ID: <43232.c403319101@nixpkgs.nixlore.dev>
In-Reply-To: <43232@nixpkgs.nixlore.dev>
References: <43232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43232#issuecomment-403319101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43232&attempt_id=e27f4e7e-054b-4dd8-b6c6-c453944f0b4a)

Attempted: xorg.xkeyboardconfig

Partial log (click to expand)
```
make[2]: Leaving directory '/build/xkeyboard-config-2.24'
make[1]: Leaving directory '/build/xkeyboard-config-2.24'
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pj92fh27h5jy2shfcx8gg3agiz87z0v5-xkeyboard-config-2.23.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pj92fh27h5jy2shfcx8gg3agiz87z0v5-xkeyboard-config-2.23.1/lib
patching script interpreter paths in /nix/store/pj92fh27h5jy2shfcx8gg3agiz87z0v5-xkeyboard-config-2.23.1
checking for references to /build in /nix/store/pj92fh27h5jy2shfcx8gg3agiz87z0v5-xkeyboard-config-2.23.1...
/nix/store/pj92fh27h5jy2shfcx8gg3agiz87z0v5-xkeyboard-config-2.23.1
```
