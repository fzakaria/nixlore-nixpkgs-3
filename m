From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chunksync: 0.3 -> 0.4
Date: Wed, 14 Mar 2018 08:52:25 +0000
Message-ID: <36968.c372947129@nixpkgs.nixlore.dev>
In-Reply-To: <36968@nixpkgs.nixlore.dev>
References: <36968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36968#issuecomment-372947129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36968&attempt_id=d48b18df-4ae4-4cc3-b1d4-3b91025778bb)

Attempted: chunksync

Partial log (click to expand)
```
install -m 644 chunksync.1.gz /nix/store/5hawgmj30r0l000idiz0v2275f0alzdc-chunksync-0.4/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5hawgmj30r0l000idiz0v2275f0alzdc-chunksync-0.4
shrinking /nix/store/5hawgmj30r0l000idiz0v2275f0alzdc-chunksync-0.4/bin/chunksync
gzipping man pages under /nix/store/5hawgmj30r0l000idiz0v2275f0alzdc-chunksync-0.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5hawgmj30r0l000idiz0v2275f0alzdc-chunksync-0.4/bin
patching script interpreter paths in /nix/store/5hawgmj30r0l000idiz0v2275f0alzdc-chunksync-0.4
checking for references to /build in /nix/store/5hawgmj30r0l000idiz0v2275f0alzdc-chunksync-0.4...
/nix/store/5hawgmj30r0l000idiz0v2275f0alzdc-chunksync-0.4
```
