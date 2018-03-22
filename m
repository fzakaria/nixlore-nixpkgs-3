From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.39 -> 1.40
Date: Thu, 22 Mar 2018 09:22:41 +0000
Message-ID: <37601.c375230443@nixpkgs.nixlore.dev>
In-Reply-To: <37601@nixpkgs.nixlore.dev>
References: <37601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37601#issuecomment-375230443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37601&attempt_id=75992350-1f00-4018-b246-5a73ec95a74e)

Attempted: rclone

Partial log (click to expand)
```
/nix/store/8xzinn9lmci3fawhcl7n5jryqp15xr23-rclone-1.40/share/go/src/github.com/ncw/rclone/cmd/info/all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/8xzinn9lmci3fawhcl7n5jryqp15xr23-rclone-1.40/share/go/src/github.com/ncw/rclone/cmd/serve/restic/restic-test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/8xzinn9lmci3fawhcl7n5jryqp15xr23-rclone-1.40/share/go/src/github.com/ncw/rclone/docs/content/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/8xzinn9lmci3fawhcl7n5jryqp15xr23-rclone-1.40...
shrinking RPATHs of ELF executables and libraries in /nix/store/9qs517kwkr97l701fk34xj4q9723haaj-rclone-1.40-man
gzipping man pages under /nix/store/9qs517kwkr97l701fk34xj4q9723haaj-rclone-1.40-man/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/9qs517kwkr97l701fk34xj4q9723haaj-rclone-1.40-man
checking for references to /build in /nix/store/9qs517kwkr97l701fk34xj4q9723haaj-rclone-1.40-man...
/nix/store/524si8m0br8zsd3iq4jagx58fap1d9rm-rclone-1.40-bin
```
