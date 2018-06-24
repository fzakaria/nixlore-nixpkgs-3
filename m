From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.libsysstat: 0.4.0 -> 0.4.1
Date: Sun, 24 Jun 2018 04:22:52 +0000
Message-ID: <42486.c399727910@nixpkgs.nixlore.dev>
In-Reply-To: <42486@nixpkgs.nixlore.dev>
References: <42486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42486#issuecomment-399727910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42486&attempt_id=a0e0b274-0fef-4d1d-8920-a01974b18d09)

Attempted: lxqt.libsysstat

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n6dins6prgmhp4jb1x7iih366ln6bygb-libsysstat-0.4.1
shrinking /nix/store/n6dins6prgmhp4jb1x7iih366ln6bygb-libsysstat-0.4.1/lib/libsysstat-qt5.so.0.4.1
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n6dins6prgmhp4jb1x7iih366ln6bygb-libsysstat-0.4.1/lib
patching script interpreter paths in /nix/store/n6dins6prgmhp4jb1x7iih366ln6bygb-libsysstat-0.4.1
checking for references to /build in /nix/store/n6dins6prgmhp4jb1x7iih366ln6bygb-libsysstat-0.4.1...
postPatchMkspecs
/nix/store/n6dins6prgmhp4jb1x7iih366ln6bygb-libsysstat-0.4.1
```
