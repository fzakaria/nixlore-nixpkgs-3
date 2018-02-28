From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par2cmdline: 0.7.3 -> 0.8.0
Date: Wed, 28 Feb 2018 11:05:44 +0000
Message-ID: <35951.c369205753@nixpkgs.nixlore.dev>
In-Reply-To: <35951@nixpkgs.nixlore.dev>
References: <35951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35951#issuecomment-369205753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35951&attempt_id=6a5bdb0f-ad6e-4346-b705-18c28e9f0ac1)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kq5pzb2mpglvj45fzzv6403wa60l9id2-par2cmdline-0.8.0
shrinking /nix/store/kq5pzb2mpglvj45fzzv6403wa60l9id2-par2cmdline-0.8.0/bin/par2
gzipping man pages under /nix/store/kq5pzb2mpglvj45fzzv6403wa60l9id2-par2cmdline-0.8.0/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kq5pzb2mpglvj45fzzv6403wa60l9id2-par2cmdline-0.8.0/bin
patching script interpreter paths in /nix/store/kq5pzb2mpglvj45fzzv6403wa60l9id2-par2cmdline-0.8.0
checking for references to /build in /nix/store/kq5pzb2mpglvj45fzzv6403wa60l9id2-par2cmdline-0.8.0...
/nix/store/kq5pzb2mpglvj45fzzv6403wa60l9id2-par2cmdline-0.8.0
```
