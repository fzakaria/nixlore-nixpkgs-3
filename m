From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: 1.0.2 -> 1.0.3
Date: Tue, 20 Mar 2018 20:37:53 +0000
Message-ID: <37487.c374748045@nixpkgs.nixlore.dev>
In-Reply-To: <37487@nixpkgs.nixlore.dev>
References: <37487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37487#issuecomment-374748045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37487&attempt_id=48ac8087-499e-4462-870b-571bf12e11c4)

Attempted: rpcbind

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qcbfy7pfj8l1pd0nphr17av9p8xzqk4r-rpcbind-0.2.4
shrinking /nix/store/qcbfy7pfj8l1pd0nphr17av9p8xzqk4r-rpcbind-0.2.4/bin/rpcinfo
shrinking /nix/store/qcbfy7pfj8l1pd0nphr17av9p8xzqk4r-rpcbind-0.2.4/bin/rpcbind
gzipping man pages under /nix/store/qcbfy7pfj8l1pd0nphr17av9p8xzqk4r-rpcbind-0.2.4/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qcbfy7pfj8l1pd0nphr17av9p8xzqk4r-rpcbind-0.2.4/bin
patching script interpreter paths in /nix/store/qcbfy7pfj8l1pd0nphr17av9p8xzqk4r-rpcbind-0.2.4
checking for references to /build in /nix/store/qcbfy7pfj8l1pd0nphr17av9p8xzqk4r-rpcbind-0.2.4...
/nix/store/qcbfy7pfj8l1pd0nphr17av9p8xzqk4r-rpcbind-0.2.4
```
