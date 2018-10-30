From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: 5.0.1 -> 5.1.0
Date: Tue, 30 Oct 2018 21:51:15 +0000
Message-ID: <49374.c434483274@nixpkgs.nixlore.dev>
In-Reply-To: <49374@nixpkgs.nixlore.dev>
References: <49374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49374#issuecomment-434483274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49374&attempt_id=ef0b0d90-26af-4e11-af26-c78b524de09a)

Attempted: jemalloc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x4jsks46f7ndgj9xhkjjxp7995mnk1jy-jemalloc-5.1.0
shrinking /nix/store/x4jsks46f7ndgj9xhkjjxp7995mnk1jy-jemalloc-5.1.0/lib/libjemalloc.so.2
gzipping man pages under /nix/store/x4jsks46f7ndgj9xhkjjxp7995mnk1jy-jemalloc-5.1.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x4jsks46f7ndgj9xhkjjxp7995mnk1jy-jemalloc-5.1.0/lib  /nix/store/x4jsks46f7ndgj9xhkjjxp7995mnk1jy-jemalloc-5.1.0/bin
patching script interpreter paths in /nix/store/x4jsks46f7ndgj9xhkjjxp7995mnk1jy-jemalloc-5.1.0
/nix/store/x4jsks46f7ndgj9xhkjjxp7995mnk1jy-jemalloc-5.1.0/bin/jemalloc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/x4jsks46f7ndgj9xhkjjxp7995mnk1jy-jemalloc-5.1.0/bin/jemalloc-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/x4jsks46f7ndgj9xhkjjxp7995mnk1jy-jemalloc-5.1.0...
/nix/store/x4jsks46f7ndgj9xhkjjxp7995mnk1jy-jemalloc-5.1.0
```
