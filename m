From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachefilesd: 0.10.9 -> 0.10.10
Date: Sun, 25 Feb 2018 21:23:30 +0000
Message-ID: <35577.c368345917@nixpkgs.nixlore.dev>
In-Reply-To: <35577@nixpkgs.nixlore.dev>
References: <35577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35577#issuecomment-368345917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35577&attempt_id=630a3100-1244-4543-8f9f-a3a24973cce3)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z4fyga7gih9p2803qhq64fx6xgfvvss6-cachefilesd-0.10.10
shrinking /nix/store/z4fyga7gih9p2803qhq64fx6xgfvvss6-cachefilesd-0.10.10/sbin/cachefilesd
gzipping man pages under /nix/store/z4fyga7gih9p2803qhq64fx6xgfvvss6-cachefilesd-0.10.10/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4fyga7gih9p2803qhq64fx6xgfvvss6-cachefilesd-0.10.10/sbin
patching script interpreter paths in /nix/store/z4fyga7gih9p2803qhq64fx6xgfvvss6-cachefilesd-0.10.10
checking for references to /build in /nix/store/z4fyga7gih9p2803qhq64fx6xgfvvss6-cachefilesd-0.10.10...
moving /nix/store/z4fyga7gih9p2803qhq64fx6xgfvvss6-cachefilesd-0.10.10/sbin/* to /nix/store/z4fyga7gih9p2803qhq64fx6xgfvvss6-cachefilesd-0.10.10/bin
/nix/store/z4fyga7gih9p2803qhq64fx6xgfvvss6-cachefilesd-0.10.10
```
