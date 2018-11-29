From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 2.0.0 -> 2.1.1
Date: Thu, 29 Nov 2018 20:03:32 +0000
Message-ID: <51247.c442974005@nixpkgs.nixlore.dev>
In-Reply-To: <51247@nixpkgs.nixlore.dev>
References: <51247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51247#issuecomment-442974005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51247&attempt_id=c9a8b617-5085-4646-a5de-fcb9fcdde94c)

Attempted: cockroachdb

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1224r89lmcbjk85wfwam39zmais4ihil-cockroach-2.1.1-bin/bin
patching script interpreter paths in /nix/store/1224r89lmcbjk85wfwam39zmais4ihil-cockroach-2.1.1-bin
checking for references to /build in /nix/store/1224r89lmcbjk85wfwam39zmais4ihil-cockroach-2.1.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/c4ffsfhkk1nf923ygvqksr7y3j2xrjk7-cockroach-2.1.1-man
gzipping man pages under /nix/store/c4ffsfhkk1nf923ygvqksr7y3j2xrjk7-cockroach-2.1.1-man/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c4ffsfhkk1nf923ygvqksr7y3j2xrjk7-cockroach-2.1.1-man
checking for references to /build in /nix/store/c4ffsfhkk1nf923ygvqksr7y3j2xrjk7-cockroach-2.1.1-man...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/1224r89lmcbjk85wfwam39zmais4ihil-cockroach-2.1.1-bin
```
