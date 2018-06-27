From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.41 -> 1.42
Date: Wed, 27 Jun 2018 15:39:50 +0000
Message-ID: <42652.c400722421@nixpkgs.nixlore.dev>
In-Reply-To: <42652@nixpkgs.nixlore.dev>
References: <42652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42652#issuecomment-400722421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42652&attempt_id=a1f8c926-faf4-441d-88c6-77f56a8289ed)

Attempted: rclone

Partial log (click to expand)
```
/nix/store/wjn02pnvdvyzkhnl6khjk9ghdm5bvw4a-rclone-1.42/share/go/src/github.com/ncw/rclone/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/wjn02pnvdvyzkhnl6khjk9ghdm5bvw4a-rclone-1.42/share/go/src/github.com/ncw/rclone/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/wjn02pnvdvyzkhnl6khjk9ghdm5bvw4a-rclone-1.42/share/go/src/github.com/ncw/rclone/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/wjn02pnvdvyzkhnl6khjk9ghdm5bvw4a-rclone-1.42/share/go/src/github.com/ncw/rclone/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/wjn02pnvdvyzkhnl6khjk9ghdm5bvw4a-rclone-1.42/share/go/src/github.com/ncw/rclone/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/wjn02pnvdvyzkhnl6khjk9ghdm5bvw4a-rclone-1.42/share/go/src/github.com/ncw/rclone/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash -e"
gzipping man pages under /nix/store/hk47bl605850q6ga6yvd2x82y4y2w25v-rclone-1.42-man/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hk47bl605850q6ga6yvd2x82y4y2w25v-rclone-1.42-man
/nix/store/k5nf9h037n2qld2jyd5va4czvjzb5sc4-rclone-1.42-bin
```
