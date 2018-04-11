From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.2.0 -> 0.2.1
Date: Wed, 11 Apr 2018 17:19:42 +0000
Message-ID: <38770.c380530115@nixpkgs.nixlore.dev>
In-Reply-To: <38770@nixpkgs.nixlore.dev>
References: <38770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38770#issuecomment-380530115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38770&attempt_id=04ec56d6-3783-4569-aa9d-bbfff5405fe5)

Attempted: bubblewrap

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-bubblewrap-0.2.1.drv-0/bubblewrap-0.2.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a54avihgaaq1sqzr4rw3i3x93vp5iyak-bubblewrap-0.2.1
shrinking /nix/store/a54avihgaaq1sqzr4rw3i3x93vp5iyak-bubblewrap-0.2.1/bin/bwrap
gzipping man pages under /nix/store/a54avihgaaq1sqzr4rw3i3x93vp5iyak-bubblewrap-0.2.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a54avihgaaq1sqzr4rw3i3x93vp5iyak-bubblewrap-0.2.1/bin
patching script interpreter paths in /nix/store/a54avihgaaq1sqzr4rw3i3x93vp5iyak-bubblewrap-0.2.1
checking for references to /tmp/nix-build-bubblewrap-0.2.1.drv-0 in /nix/store/a54avihgaaq1sqzr4rw3i3x93vp5iyak-bubblewrap-0.2.1...
/nix/store/a54avihgaaq1sqzr4rw3i3x93vp5iyak-bubblewrap-0.2.1
```
