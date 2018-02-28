From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newt: 0.52.15 -> 0.52.20
Date: Wed, 28 Feb 2018 02:17:44 +0000
Message-ID: <35919.c369097782@nixpkgs.nixlore.dev>
In-Reply-To: <35919@nixpkgs.nixlore.dev>
References: <35919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35919#issuecomment-369097782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35919&attempt_id=30677a93-c28a-476d-b8e7-3c0d547d5df4)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xbjik2b7dbm76gjy47mrvi27iwri304z-newt-0.52.20
shrinking /nix/store/xbjik2b7dbm76gjy47mrvi27iwri304z-newt-0.52.20/bin/whiptail
shrinking /nix/store/xbjik2b7dbm76gjy47mrvi27iwri304z-newt-0.52.20/lib/libnewt.so.0.52.20
gzipping man pages under /nix/store/xbjik2b7dbm76gjy47mrvi27iwri304z-newt-0.52.20/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xbjik2b7dbm76gjy47mrvi27iwri304z-newt-0.52.20/lib  /nix/store/xbjik2b7dbm76gjy47mrvi27iwri304z-newt-0.52.20/bin 
patching script interpreter paths in /nix/store/xbjik2b7dbm76gjy47mrvi27iwri304z-newt-0.52.20
checking for references to /tmp/nix-build-newt-0.52.20.drv-0 in /nix/store/xbjik2b7dbm76gjy47mrvi27iwri304z-newt-0.52.20...
/nix/store/xbjik2b7dbm76gjy47mrvi27iwri304z-newt-0.52.20
```
