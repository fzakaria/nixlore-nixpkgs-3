From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplehttp2server: init at 3.1.3
Date: Sat, 17 Feb 2018 00:00:44 +0000
Message-ID: <35062.c366393047@nixpkgs.nixlore.dev>
In-Reply-To: <35062@nixpkgs.nixlore.dev>
References: <35062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35062#issuecomment-366393047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35062&attempt_id=de639914-81d6-4936-9716-46b9354d6bcd)

Partial log (click to expand)
```
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/04knq3f3pi58vcfahb02qprh4mlpyik0-simplehttp2server-3.1.3-bin/bin
patching script interpreter paths in /nix/store/04knq3f3pi58vcfahb02qprh4mlpyik0-simplehttp2server-3.1.3-bin
checking for references to /build in /nix/store/04knq3f3pi58vcfahb02qprh4mlpyik0-simplehttp2server-3.1.3-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/srsx33ckb81j86paf51h5qb74968v7rj-simplehttp2server-3.1.3
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/srsx33ckb81j86paf51h5qb74968v7rj-simplehttp2server-3.1.3
/nix/store/srsx33ckb81j86paf51h5qb74968v7rj-simplehttp2server-3.1.3/share/go/src/github.com/GoogleChromeLabs/simplehttp2server/crosscompile.sh: interpreter directive changed from "/bin/bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/srsx33ckb81j86paf51h5qb74968v7rj-simplehttp2server-3.1.3...
/nix/store/04knq3f3pi58vcfahb02qprh4mlpyik0-simplehttp2server-3.1.3-bin
```
