From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: 0.14.0 -> 0.17.0 & 1.1.0 -> 1.2.1
Date: Tue, 27 Nov 2018 21:12:11 +0000
Message-ID: <51143.c442218608@nixpkgs.nixlore.dev>
In-Reply-To: <51143@nixpkgs.nixlore.dev>
References: <51143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51143#issuecomment-442218608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51143&attempt_id=6e05c6e8-2db2-4192-8329-19a4d4f25920)

Attempted: spdlog

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/84knlhici04fp64wd2x2cj7x13c870sh-spdlog-1.2.1
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/84knlhici04fp64wd2x2cj7x13c870sh-spdlog-1.2.1/lib
patching script interpreter paths in /nix/store/84knlhici04fp64wd2x2cj7x13c870sh-spdlog-1.2.1
checking for references to /build in /nix/store/84knlhici04fp64wd2x2cj7x13c870sh-spdlog-1.2.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/a6bvzgwjrwk7q4xl7mq8z8idxwdr926i-spdlog-1.2.1-doc
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a6bvzgwjrwk7q4xl7mq8z8idxwdr926i-spdlog-1.2.1-doc
checking for references to /build in /nix/store/a6bvzgwjrwk7q4xl7mq8z8idxwdr926i-spdlog-1.2.1-doc...
/nix/store/84knlhici04fp64wd2x2cj7x13c870sh-spdlog-1.2.1
```
