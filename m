From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastebinit: 1.4.1 -> 1.5
Date: Wed, 28 Feb 2018 11:06:00 +0000
Message-ID: <35953.c369205820@nixpkgs.nixlore.dev>
In-Reply-To: <35953@nixpkgs.nixlore.dev>
References: <35953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35953#issuecomment-369205820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35953&attempt_id=2073353c-9760-4725-b3fd-d5c44bdd7694)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jkb5hxqas4lb99nyl9k8rfik0z52i7l5-pastebinit-1.5
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jkb5hxqas4lb99nyl9k8rfik0z52i7l5-pastebinit-1.5/bin
patching script interpreter paths in /nix/store/jkb5hxqas4lb99nyl9k8rfik0z52i7l5-pastebinit-1.5
/nix/store/jkb5hxqas4lb99nyl9k8rfik0z52i7l5-pastebinit-1.5/bin/pastebinit: interpreter directive changed from "/usr/bin/python3" to "/nix/store/dagm5w65b1hxds01xglsfxzbryg3588y-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/jkb5hxqas4lb99nyl9k8rfik0z52i7l5-pastebinit-1.5...
/nix/store/jkb5hxqas4lb99nyl9k8rfik0z52i7l5-pastebinit-1.5
```
