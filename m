From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.4.8 -> 0.4.9
Date: Mon, 25 Jun 2018 18:39:14 +0000
Message-ID: <42573.c400053255@nixpkgs.nixlore.dev>
In-Reply-To: <42573@nixpkgs.nixlore.dev>
References: <42573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42573#issuecomment-400053255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42573&attempt_id=3f241ed3-0d72-4822-98ed-9a158e7f77ab)

Attempted: xidlehook

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j9c5md902b7953pgj2wdf1bl4w623qk2-xidlehook-0.4.9
shrinking /nix/store/j9c5md902b7953pgj2wdf1bl4w623qk2-xidlehook-0.4.9/bin/xidlehook
shrinking RPATHs of ELF executables and libraries in /nix/store/j9c5md902b7953pgj2wdf1bl4w623qk2-xidlehook-0.4.9
shrinking /nix/store/j9c5md902b7953pgj2wdf1bl4w623qk2-xidlehook-0.4.9/bin/xidlehook
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j9c5md902b7953pgj2wdf1bl4w623qk2-xidlehook-0.4.9/bin
patching script interpreter paths in /nix/store/j9c5md902b7953pgj2wdf1bl4w623qk2-xidlehook-0.4.9
checking for references to /build in /nix/store/j9c5md902b7953pgj2wdf1bl4w623qk2-xidlehook-0.4.9...
warning: working around a Linux kernel bug by creating a hole of 1826816 bytes in ‘/nix/store/j9c5md902b7953pgj2wdf1bl4w623qk2-xidlehook-0.4.9/bin/xidlehook’
/nix/store/j9c5md902b7953pgj2wdf1bl4w623qk2-xidlehook-0.4.9
```
