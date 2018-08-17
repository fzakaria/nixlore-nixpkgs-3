From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: 1.16.0 -> 1.16.2
Date: Fri, 17 Aug 2018 07:07:16 +0000
Message-ID: <45201.c413777766@nixpkgs.nixlore.dev>
In-Reply-To: <45201@nixpkgs.nixlore.dev>
References: <45201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45201#issuecomment-413777766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45201&attempt_id=9983e274-5f58-4521-8a9f-e57173886da2)

Attempted: libmbim

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g7f1j96c4s0mq741h5xkazxqmq2p93ww-libmbim-1.16.2-dev
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g7f1j96c4s0mq741h5xkazxqmq2p93ww-libmbim-1.16.2-dev/lib
patching script interpreter paths in /nix/store/g7f1j96c4s0mq741h5xkazxqmq2p93ww-libmbim-1.16.2-dev
checking for references to /build in /nix/store/g7f1j96c4s0mq741h5xkazxqmq2p93ww-libmbim-1.16.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/d2dvpma7rax1rqavfabsr3cd221scbnv-libmbim-1.16.2-man
gzipping man pages under /nix/store/d2dvpma7rax1rqavfabsr3cd221scbnv-libmbim-1.16.2-man/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d2dvpma7rax1rqavfabsr3cd221scbnv-libmbim-1.16.2-man
checking for references to /build in /nix/store/d2dvpma7rax1rqavfabsr3cd221scbnv-libmbim-1.16.2-man...
```
