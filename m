From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2fs-tools: 1.10.0 -> 1.11.0
Date: Wed, 18 Jul 2018 11:45:31 +0000
Message-ID: <43715.c405902935@nixpkgs.nixlore.dev>
In-Reply-To: <43715@nixpkgs.nixlore.dev>
References: <43715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43715#issuecomment-405902935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43715&attempt_id=72739951-638a-4622-ade2-3f0dfc3e1cc8)

Attempted: f2fs-tools

Partial log (click to expand)
```
shrinking /nix/store/b024idsgslvyl589p0x5rhg7bhr1hp44-f2fs-tools-1.11.0/sbin/sg_write_buffer
shrinking /nix/store/b024idsgslvyl589p0x5rhg7bhr1hp44-f2fs-tools-1.11.0/sbin/f2fscrypt
shrinking /nix/store/b024idsgslvyl589p0x5rhg7bhr1hp44-f2fs-tools-1.11.0/sbin/fsck.f2fs
gzipping man pages under /nix/store/b024idsgslvyl589p0x5rhg7bhr1hp44-f2fs-tools-1.11.0/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b024idsgslvyl589p0x5rhg7bhr1hp44-f2fs-tools-1.11.0/lib  /nix/store/b024idsgslvyl589p0x5rhg7bhr1hp44-f2fs-tools-1.11.0/sbin
patching script interpreter paths in /nix/store/b024idsgslvyl589p0x5rhg7bhr1hp44-f2fs-tools-1.11.0
checking for references to /build in /nix/store/b024idsgslvyl589p0x5rhg7bhr1hp44-f2fs-tools-1.11.0...
moving /nix/store/b024idsgslvyl589p0x5rhg7bhr1hp44-f2fs-tools-1.11.0/sbin/* to /nix/store/b024idsgslvyl589p0x5rhg7bhr1hp44-f2fs-tools-1.11.0/bin
/nix/store/b024idsgslvyl589p0x5rhg7bhr1hp44-f2fs-tools-1.11.0
```
