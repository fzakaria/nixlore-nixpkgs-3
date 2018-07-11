From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kail: init at 0.6.0
Date: Wed, 11 Jul 2018 10:11:30 +0000
Message-ID: <43278.c404117636@nixpkgs.nixlore.dev>
In-Reply-To: <43278@nixpkgs.nixlore.dev>
References: <43278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43278#issuecomment-404117636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43278&attempt_id=ba800b11-7e82-401f-bc8d-a554fc0e9e0d)

Attempted: kail

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/6q4sn3q6msk5qf7r12j30v16n4hmgxh9-kail-0.6.0-bin/bin
patching script interpreter paths in /nix/store/6q4sn3q6msk5qf7r12j30v16n4hmgxh9-kail-0.6.0-bin
checking for references to /build in /nix/store/6q4sn3q6msk5qf7r12j30v16n4hmgxh9-kail-0.6.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/41sliy8qdsjvfsmz4fgdbras63nms2rm-kail-0.6.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/41sliy8qdsjvfsmz4fgdbras63nms2rm-kail-0.6.0
/nix/store/41sliy8qdsjvfsmz4fgdbras63nms2rm-kail-0.6.0/share/go/src/github.com/boz/kail/_example/demo.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/41sliy8qdsjvfsmz4fgdbras63nms2rm-kail-0.6.0/share/go/src/github.com/boz/kail/release.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/41sliy8qdsjvfsmz4fgdbras63nms2rm-kail-0.6.0...
/nix/store/6q4sn3q6msk5qf7r12j30v16n4hmgxh9-kail-0.6.0-bin
```
