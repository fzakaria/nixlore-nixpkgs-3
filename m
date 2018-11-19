From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.guessit: 3.0.0 -> 3.0.3
Date: Mon, 19 Nov 2018 22:58:33 +0000
Message-ID: <50624.c440072849@nixpkgs.nixlore.dev>
In-Reply-To: <50624@nixpkgs.nixlore.dev>
References: <50624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50624#issuecomment-440072849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50624&attempt_id=125f6935-f5d5-4d89-b3ba-ffeabc9863a5)

Attempted: python27Packages.subliminal

The following builds were skipped because they don't evaluate on aarch64-linux: python3Packages.subliminal

Partial log (click to expand)
```
Successfully installed subliminal-2.0.5
/build/subliminal-2.0.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0xqgw7nw5fbjvnh54jxns1i94lsq1057-subliminal-2.0.5
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0xqgw7nw5fbjvnh54jxns1i94lsq1057-subliminal-2.0.5/lib  /nix/store/0xqgw7nw5fbjvnh54jxns1i94lsq1057-subliminal-2.0.5/bin
patching script interpreter paths in /nix/store/0xqgw7nw5fbjvnh54jxns1i94lsq1057-subliminal-2.0.5
checking for references to /build in /nix/store/0xqgw7nw5fbjvnh54jxns1i94lsq1057-subliminal-2.0.5...
wrapping `/nix/store/0xqgw7nw5fbjvnh54jxns1i94lsq1057-subliminal-2.0.5/bin/subliminal'...
/nix/store/0xqgw7nw5fbjvnh54jxns1i94lsq1057-subliminal-2.0.5
```
