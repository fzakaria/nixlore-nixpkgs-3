From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.4.0 -> 1.5.0
Date: Sun, 24 Jun 2018 18:22:31 +0000
Message-ID: <42500.c399776620@nixpkgs.nixlore.dev>
In-Reply-To: <42500@nixpkgs.nixlore.dev>
References: <42500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42500#issuecomment-399776620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42500&attempt_id=0924e054-9524-468d-b7a2-f349537e8007)

Attempted: hcloud

Partial log (click to expand)
```
/nix/store/ma0i6l3c7fzhb2fxnm8y0vkak5wg831d-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/vendor/github.com/spf13/pflag/verify/all.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/ma0i6l3c7fzhb2fxnm8y0vkak5wg831d-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/vendor/github.com/spf13/pflag/verify/gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/ma0i6l3c7fzhb2fxnm8y0vkak5wg831d-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/vendor/github.com/spf13/pflag/verify/golint.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/ma0i6l3c7fzhb2fxnm8y0vkak5wg831d-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/ma0i6l3c7fzhb2fxnm8y0vkak5wg831d-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/ma0i6l3c7fzhb2fxnm8y0vkak5wg831d-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/ma0i6l3c7fzhb2fxnm8y0vkak5wg831d-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/ma0i6l3c7fzhb2fxnm8y0vkak5wg831d-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ma0i6l3c7fzhb2fxnm8y0vkak5wg831d-hcloud-1.5.0...
/nix/store/v9w9l7wik1npxdysi1dc5lmkmnyxdg7p-hcloud-1.5.0-bin
```
