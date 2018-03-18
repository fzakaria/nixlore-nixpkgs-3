From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exempi: 2.4.4 -> 2.4.5
Date: Sun, 18 Mar 2018 00:46:14 +0000
Message-ID: <37286.c373963916@nixpkgs.nixlore.dev>
In-Reply-To: <37286@nixpkgs.nixlore.dev>
References: <37286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37286#issuecomment-373963916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37286&attempt_id=b8e66153-dc4e-48ff-af66-f15f2ecb72cf)

Attempted: exempi

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gy3s0fyypk1c66dfvbssd4p29rmkgx2k-exempi-2.4.5
shrinking /nix/store/gy3s0fyypk1c66dfvbssd4p29rmkgx2k-exempi-2.4.5/bin/exempi
shrinking /nix/store/gy3s0fyypk1c66dfvbssd4p29rmkgx2k-exempi-2.4.5/lib/libexempi.so.3.4.5
gzipping man pages under /nix/store/gy3s0fyypk1c66dfvbssd4p29rmkgx2k-exempi-2.4.5/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gy3s0fyypk1c66dfvbssd4p29rmkgx2k-exempi-2.4.5/lib  /nix/store/gy3s0fyypk1c66dfvbssd4p29rmkgx2k-exempi-2.4.5/bin
patching script interpreter paths in /nix/store/gy3s0fyypk1c66dfvbssd4p29rmkgx2k-exempi-2.4.5
checking for references to /build in /nix/store/gy3s0fyypk1c66dfvbssd4p29rmkgx2k-exempi-2.4.5...
/nix/store/gy3s0fyypk1c66dfvbssd4p29rmkgx2k-exempi-2.4.5
```
