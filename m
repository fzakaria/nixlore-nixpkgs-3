From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peek: 1.2.0 -> 1.2.2
Date: Wed, 28 Feb 2018 03:05:23 +0000
Message-ID: <35956.c369106130@nixpkgs.nixlore.dev>
In-Reply-To: <35956@nixpkgs.nixlore.dev>
References: <35956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35956#issuecomment-369106130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35956&attempt_id=8f40efec-f64c-4f34-9fa1-b67e7f8c656c)

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/yliisdhqdlkyp3l95as34c04j45z5j87-peek-1.2.2/bin/peek
shrinking RPATHs of ELF executables and libraries in /nix/store/yliisdhqdlkyp3l95as34c04j45z5j87-peek-1.2.2
shrinking /nix/store/yliisdhqdlkyp3l95as34c04j45z5j87-peek-1.2.2/bin/.peek-wrapped
gzipping man pages under /nix/store/yliisdhqdlkyp3l95as34c04j45z5j87-peek-1.2.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yliisdhqdlkyp3l95as34c04j45z5j87-peek-1.2.2/bin 
patching script interpreter paths in /nix/store/yliisdhqdlkyp3l95as34c04j45z5j87-peek-1.2.2
checking for references to /tmp/nix-build-peek-1.2.2.drv-0 in /nix/store/yliisdhqdlkyp3l95as34c04j45z5j87-peek-1.2.2...
/nix/store/yliisdhqdlkyp3l95as34c04j45z5j87-peek-1.2.2
```
