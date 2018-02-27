From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: 3.12.3 -> 3.13.0
Date: Tue, 27 Feb 2018 06:29:12 +0000
Message-ID: <35826.c368761783@nixpkgs.nixlore.dev>
In-Reply-To: <35826@nixpkgs.nixlore.dev>
References: <35826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35826#issuecomment-368761783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35826&attempt_id=3dd74af3-2ca0-4c43-acb3-cfe516141f36)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9z4ijhdqqrfyq3np7nq31f57z2ddbnbg-logrotate-3.13.0
shrinking /nix/store/9z4ijhdqqrfyq3np7nq31f57z2ddbnbg-logrotate-3.13.0/sbin/logrotate
gzipping man pages under /nix/store/9z4ijhdqqrfyq3np7nq31f57z2ddbnbg-logrotate-3.13.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9z4ijhdqqrfyq3np7nq31f57z2ddbnbg-logrotate-3.13.0/sbin
patching script interpreter paths in /nix/store/9z4ijhdqqrfyq3np7nq31f57z2ddbnbg-logrotate-3.13.0
checking for references to /build in /nix/store/9z4ijhdqqrfyq3np7nq31f57z2ddbnbg-logrotate-3.13.0...
moving /nix/store/9z4ijhdqqrfyq3np7nq31f57z2ddbnbg-logrotate-3.13.0/sbin/* to /nix/store/9z4ijhdqqrfyq3np7nq31f57z2ddbnbg-logrotate-3.13.0/bin
/nix/store/9z4ijhdqqrfyq3np7nq31f57z2ddbnbg-logrotate-3.13.0
```
