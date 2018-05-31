From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: 0.8.3 -> 0.8.5
Date: Thu, 31 May 2018 17:44:41 +0000
Message-ID: <41288.c393615709@nixpkgs.nixlore.dev>
In-Reply-To: <41288@nixpkgs.nixlore.dev>
References: <41288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41288#issuecomment-393615709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41288&attempt_id=1fbd9464-8390-4f7f-8db5-ecdf2fc8748d)

Attempted: nftables

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/n7q4qjgbc3f00b9mbirypa4f2s51y29s-nftables-0.8.5
shrinking /nix/store/n7q4qjgbc3f00b9mbirypa4f2s51y29s-nftables-0.8.5/sbin/nft
shrinking /nix/store/n7q4qjgbc3f00b9mbirypa4f2s51y29s-nftables-0.8.5/lib/libnftables.so.0.0.0
gzipping man pages under /nix/store/n7q4qjgbc3f00b9mbirypa4f2s51y29s-nftables-0.8.5/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n7q4qjgbc3f00b9mbirypa4f2s51y29s-nftables-0.8.5/lib  /nix/store/n7q4qjgbc3f00b9mbirypa4f2s51y29s-nftables-0.8.5/sbin
patching script interpreter paths in /nix/store/n7q4qjgbc3f00b9mbirypa4f2s51y29s-nftables-0.8.5
checking for references to /build in /nix/store/n7q4qjgbc3f00b9mbirypa4f2s51y29s-nftables-0.8.5...
moving /nix/store/n7q4qjgbc3f00b9mbirypa4f2s51y29s-nftables-0.8.5/sbin/* to /nix/store/n7q4qjgbc3f00b9mbirypa4f2s51y29s-nftables-0.8.5/bin
/nix/store/n7q4qjgbc3f00b9mbirypa4f2s51y29s-nftables-0.8.5
```
