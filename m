From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinear: 2.20 -> 2.21
Date: Sat, 13 Oct 2018 09:26:59 +0000
Message-ID: <48304.c429525605@nixpkgs.nixlore.dev>
In-Reply-To: <48304@nixpkgs.nixlore.dev>
References: <48304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48304#issuecomment-429525605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48304&attempt_id=b7ba304b-d3e1-49f0-8cc6-f5772bc8e269)

Attempted: liblinear

Partial log (click to expand)
```
        SHARED_LIB_FLAG="-dynamiclib -Wl,-install_name,liblinear.so.3"; \
else \
        SHARED_LIB_FLAG="-shared -Wl,-soname,liblinear.so.3"; \
fi; \
clang++ ${SHARED_LIB_FLAG} linear.o tron.o blas/blas.a -o liblinear.so.3
installing
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n7dp3vd5q2bdjadav7xpdwr64684h7ws-liblinear-2.21/lib  /nix/store/n7dp3vd5q2bdjadav7xpdwr64684h7ws-liblinear-2.21/bin
patching script interpreter paths in /nix/store/n7dp3vd5q2bdjadav7xpdwr64684h7ws-liblinear-2.21
```
