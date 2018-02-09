From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: fix building on darwin
Date: Fri, 09 Feb 2018 16:00:50 +0000
Message-ID: <34765.c364475359@nixpkgs.nixlore.dev>
In-Reply-To: <34765@nixpkgs.nixlore.dev>
References: <34765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34765#issuecomment-364475359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34765&attempt_id=0beb9d54-d304-4747-8135-1d7459eca521)

Partial log (click to expand)
```
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1rqlvyam9jgbwsf4gm6g6mbmfyn7aizj-libproxy-0.4.15/lib  /nix/store/1rqlvyam9jgbwsf4gm6g6mbmfyn7aizj-libproxy-0.4.15/libexec  /nix/store/1rqlvyam9jgbwsf4gm6g6mbmfyn7aizj-libproxy-0.4.15/bin
patching script interpreter paths in /nix/store/1rqlvyam9jgbwsf4gm6g6mbmfyn7aizj-libproxy-0.4.15
checking for references to /build in /nix/store/1rqlvyam9jgbwsf4gm6g6mbmfyn7aizj-libproxy-0.4.15...
shrinking RPATHs of ELF executables and libraries in /nix/store/qm2i6i21ipi43w7409w5wpiallpx1f3l-libproxy-0.4.15-dev
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qm2i6i21ipi43w7409w5wpiallpx1f3l-libproxy-0.4.15-dev/lib
patching script interpreter paths in /nix/store/qm2i6i21ipi43w7409w5wpiallpx1f3l-libproxy-0.4.15-dev
checking for references to /build in /nix/store/qm2i6i21ipi43w7409w5wpiallpx1f3l-libproxy-0.4.15-dev...
/nix/store/1rqlvyam9jgbwsf4gm6g6mbmfyn7aizj-libproxy-0.4.15
```
