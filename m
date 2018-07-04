From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pciutils: 3.5.6 -> 3.6.0
Date: Wed, 04 Jul 2018 03:16:44 +0000
Message-ID: <42969.c402351283@nixpkgs.nixlore.dev>
In-Reply-To: <42969@nixpkgs.nixlore.dev>
References: <42969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42969#issuecomment-402351283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42969&attempt_id=d6a215c9-e94f-4303-b29e-a6ca1b1bc72f)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/c88sk38030z992bm8jbfyswkplwmdhg9-pciutils-3.6.0/sbin/setpci
shrinking /nix/store/c88sk38030z992bm8jbfyswkplwmdhg9-pciutils-3.6.0/sbin/lspci
shrinking /nix/store/c88sk38030z992bm8jbfyswkplwmdhg9-pciutils-3.6.0/lib/libpci.so.3.6.0
gzipping man pages under /nix/store/c88sk38030z992bm8jbfyswkplwmdhg9-pciutils-3.6.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c88sk38030z992bm8jbfyswkplwmdhg9-pciutils-3.6.0/lib  /nix/store/c88sk38030z992bm8jbfyswkplwmdhg9-pciutils-3.6.0/sbin
patching script interpreter paths in /nix/store/c88sk38030z992bm8jbfyswkplwmdhg9-pciutils-3.6.0
checking for references to /build in /nix/store/c88sk38030z992bm8jbfyswkplwmdhg9-pciutils-3.6.0...
moving /nix/store/c88sk38030z992bm8jbfyswkplwmdhg9-pciutils-3.6.0/sbin/* to /nix/store/c88sk38030z992bm8jbfyswkplwmdhg9-pciutils-3.6.0/bin
/nix/store/c88sk38030z992bm8jbfyswkplwmdhg9-pciutils-3.6.0
```
