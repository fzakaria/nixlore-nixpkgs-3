From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.170 -> 0.171
Date: Wed, 06 Jun 2018 12:33:55 +0000
Message-ID: <41574.c395052232@nixpkgs.nixlore.dev>
In-Reply-To: <41574@nixpkgs.nixlore.dev>
References: <41574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41574#issuecomment-395052232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41574&attempt_id=d74b63c4-1ec4-401e-b286-ff7b55c69f42)

Attempted: elfutils

Partial log (click to expand)
```
shrinking /nix/store/przp2w8q2hr0x3mwzg5xjzyflzipkn2b-elfutils-0.171/lib/elfutils/libebl_i386-0.171.so
shrinking /nix/store/przp2w8q2hr0x3mwzg5xjzyflzipkn2b-elfutils-0.171/lib/libasm-0.171.so
shrinking /nix/store/przp2w8q2hr0x3mwzg5xjzyflzipkn2b-elfutils-0.171/lib/libdw-0.171.so
shrinking /nix/store/przp2w8q2hr0x3mwzg5xjzyflzipkn2b-elfutils-0.171/lib/libelf-0.171.so
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/przp2w8q2hr0x3mwzg5xjzyflzipkn2b-elfutils-0.171/lib  /nix/store/przp2w8q2hr0x3mwzg5xjzyflzipkn2b-elfutils-0.171/bin
patching script interpreter paths in /nix/store/przp2w8q2hr0x3mwzg5xjzyflzipkn2b-elfutils-0.171
/nix/store/przp2w8q2hr0x3mwzg5xjzyflzipkn2b-elfutils-0.171/bin/eu-make-debug-archive: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/przp2w8q2hr0x3mwzg5xjzyflzipkn2b-elfutils-0.171...
/nix/store/przp2w8q2hr0x3mwzg5xjzyflzipkn2b-elfutils-0.171
```
