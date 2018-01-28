From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zncModules: backlog init at 2017-06-13
Date: Sun, 28 Jan 2018 23:50:51 +0000
Message-ID: <34310.r92071269@nixpkgs.nixlore.dev>
In-Reply-To: <34310@nixpkgs.nixlore.dev>
References: <34310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34310#pullrequestreview-92071269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34310)

Partial log (click to expand)
```
Building "backlog.so" for ZNC 1.6.5... [ ok ]
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aagm8bdb043wifxbrk33v3vb2m0zx7xs-znc-backlog-git-2017-06-13
shrinking /nix/store/aagm8bdb043wifxbrk33v3vb2m0zx7xs-znc-backlog-git-2017-06-13/lib/znc/backlog.so
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/aagm8bdb043wifxbrk33v3vb2m0zx7xs-znc-backlog-git-2017-06-13/lib
patching script interpreter paths in /nix/store/aagm8bdb043wifxbrk33v3vb2m0zx7xs-znc-backlog-git-2017-06-13
checking for references to /build in /nix/store/aagm8bdb043wifxbrk33v3vb2m0zx7xs-znc-backlog-git-2017-06-13...
/nix/store/aagm8bdb043wifxbrk33v3vb2m0zx7xs-znc-backlog-git-2017-06-13
```
