From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.41 -> 1.42
Date: Wed, 27 Jun 2018 15:37:03 +0000
Message-ID: <42652.c400721090@nixpkgs.nixlore.dev>
In-Reply-To: <42652@nixpkgs.nixlore.dev>
References: <42652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42652#issuecomment-400721090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42652&attempt_id=f9f539d9-5fb1-40e8-9acc-09a155e4ae08)

Attempted: rclone

Partial log (click to expand)
```
/nix/store/4f240ga5q0f1qz0n7yxsxrvmrq8wf9gn-rclone-1.42/share/go/src/github.com/ncw/rclone/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/4f240ga5q0f1qz0n7yxsxrvmrq8wf9gn-rclone-1.42/share/go/src/github.com/ncw/rclone/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/4f240ga5q0f1qz0n7yxsxrvmrq8wf9gn-rclone-1.42/share/go/src/github.com/ncw/rclone/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash -e"
checking for references to /build in /nix/store/4f240ga5q0f1qz0n7yxsxrvmrq8wf9gn-rclone-1.42...
shrinking RPATHs of ELF executables and libraries in /nix/store/hqv124858v6c14mq7cdyk9wggl95aj3h-rclone-1.42-man
gzipping man pages under /nix/store/hqv124858v6c14mq7cdyk9wggl95aj3h-rclone-1.42-man/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hqv124858v6c14mq7cdyk9wggl95aj3h-rclone-1.42-man
checking for references to /build in /nix/store/hqv124858v6c14mq7cdyk9wggl95aj3h-rclone-1.42-man...
/nix/store/8gnn5rl0gijz9iwm9rm2nqh3yavkapdk-rclone-1.42-bin
```
