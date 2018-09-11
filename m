From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: fix darwin build
Date: Tue, 11 Sep 2018 21:51:09 +0000
Message-ID: <46548.c420437969@nixpkgs.nixlore.dev>
In-Reply-To: <46548@nixpkgs.nixlore.dev>
References: <46548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46548#issuecomment-420437969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46548&attempt_id=72e684ea-1587-4581-8e9b-3d4df162d244)

Attempted: aria2

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qwjfacsrwcqil0yrfcnjj0bwg74xpl27-aria2-1.34.0
shrinking /nix/store/qwjfacsrwcqil0yrfcnjj0bwg74xpl27-aria2-1.34.0/bin/aria2c
gzipping man pages under /nix/store/qwjfacsrwcqil0yrfcnjj0bwg74xpl27-aria2-1.34.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qwjfacsrwcqil0yrfcnjj0bwg74xpl27-aria2-1.34.0/bin
patching script interpreter paths in /nix/store/qwjfacsrwcqil0yrfcnjj0bwg74xpl27-aria2-1.34.0
checking for references to /build in /nix/store/qwjfacsrwcqil0yrfcnjj0bwg74xpl27-aria2-1.34.0...
/nix/store/qwjfacsrwcqil0yrfcnjj0bwg74xpl27-aria2-1.34.0
```
