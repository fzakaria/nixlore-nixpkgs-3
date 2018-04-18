From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.3.0 -> 1.4.0
Date: Wed, 18 Apr 2018 10:02:55 +0000
Message-ID: <39100.c382334571@nixpkgs.nixlore.dev>
In-Reply-To: <39100@nixpkgs.nixlore.dev>
References: <39100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39100#issuecomment-382334571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39100&attempt_id=64eddbd4-c57b-4002-ae47-87f7b1ff1c57)

Attempted: hcloud

Partial log (click to expand)
```
/nix/store/r0x1mz4szhws6n5i5jgh39c7yl9xx6k2-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/vendor/github.com/spf13/pflag/verify/all.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/r0x1mz4szhws6n5i5jgh39c7yl9xx6k2-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/vendor/github.com/spf13/pflag/verify/gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/r0x1mz4szhws6n5i5jgh39c7yl9xx6k2-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/vendor/github.com/spf13/pflag/verify/golint.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/r0x1mz4szhws6n5i5jgh39c7yl9xx6k2-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/r0x1mz4szhws6n5i5jgh39c7yl9xx6k2-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/r0x1mz4szhws6n5i5jgh39c7yl9xx6k2-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/r0x1mz4szhws6n5i5jgh39c7yl9xx6k2-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/r0x1mz4szhws6n5i5jgh39c7yl9xx6k2-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/r0x1mz4szhws6n5i5jgh39c7yl9xx6k2-hcloud-1.4.0...
/nix/store/sj72yvsvjdd0rn5h05mzi70ya130lv7l-hcloud-1.4.0-bin
```
