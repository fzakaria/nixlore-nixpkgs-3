From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.freicoin: fix hash
Date: Sat, 10 Mar 2018 12:04:59 +0000
Message-ID: <36717.c372024820@nixpkgs.nixlore.dev>
In-Reply-To: <36717@nixpkgs.nixlore.dev>
References: <36717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36717#issuecomment-372024820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36717&attempt_id=5b8c5f48-1fc5-4384-9efd-e6c34f4d2595)

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bjcixaa0xjqpfk5v7jijdsj5jlghx6ab-freicoin-0.8.6-2
shrinking /nix/store/bjcixaa0xjqpfk5v7jijdsj5jlghx6ab-freicoin-0.8.6-2/bin/freicoin-qt
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bjcixaa0xjqpfk5v7jijdsj5jlghx6ab-freicoin-0.8.6-2/bin 
patching script interpreter paths in /nix/store/bjcixaa0xjqpfk5v7jijdsj5jlghx6ab-freicoin-0.8.6-2
checking for references to /tmp/nix-build-freicoin-0.8.6-2.drv-0 in /nix/store/bjcixaa0xjqpfk5v7jijdsj5jlghx6ab-freicoin-0.8.6-2...
/nix/store/bjcixaa0xjqpfk5v7jijdsj5jlghx6ab-freicoin-0.8.6-2
```
