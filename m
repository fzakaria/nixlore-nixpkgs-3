From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chunksync: 0.3 -> 0.4
Date: Wed, 14 Mar 2018 08:52:07 +0000
Message-ID: <36968.c372947052@nixpkgs.nixlore.dev>
In-Reply-To: <36968@nixpkgs.nixlore.dev>
References: <36968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36968#issuecomment-372947052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36968&attempt_id=aa2a84e4-52c3-4f03-bae9-22b7dca637a5)

Attempted: chunksync

Partial log (click to expand)
```
install -m 644 chunksync.1.gz /nix/store/bgpzi08y1w7zgv0iaisdd974mdy6pdpl-chunksync-0.4/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bgpzi08y1w7zgv0iaisdd974mdy6pdpl-chunksync-0.4
shrinking /nix/store/bgpzi08y1w7zgv0iaisdd974mdy6pdpl-chunksync-0.4/bin/chunksync
gzipping man pages under /nix/store/bgpzi08y1w7zgv0iaisdd974mdy6pdpl-chunksync-0.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bgpzi08y1w7zgv0iaisdd974mdy6pdpl-chunksync-0.4/bin 
patching script interpreter paths in /nix/store/bgpzi08y1w7zgv0iaisdd974mdy6pdpl-chunksync-0.4
checking for references to /tmp/nix-build-chunksync-0.4.drv-0 in /nix/store/bgpzi08y1w7zgv0iaisdd974mdy6pdpl-chunksync-0.4...
/nix/store/bgpzi08y1w7zgv0iaisdd974mdy6pdpl-chunksync-0.4
```
