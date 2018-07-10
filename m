From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-ibm: 0.10.0 -> 0.11.0
Date: Tue, 10 Jul 2018 22:40:38 +0000
Message-ID: <43299.c403988676@nixpkgs.nixlore.dev>
In-Reply-To: <43299@nixpkgs.nixlore.dev>
References: <43299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43299#issuecomment-403988676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43299&attempt_id=4b132397-ae34-4560-acd8-7cf0b639d1fa)

Attempted: terraform-provider-ibm

Partial log (click to expand)
```
/nix/store/fxim00mghqsx8vwvzwljm5zy0impsigh-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/posener/complete/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/fxim00mghqsx8vwvzwljm5zy0impsigh-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/ulikunitz/xz/make-docs: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/fxim00mghqsx8vwvzwljm5zy0impsigh-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/fxim00mghqsx8vwvzwljm5zy0impsigh-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/fxim00mghqsx8vwvzwljm5zy0impsigh-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/channelz/regenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/fxim00mghqsx8vwvzwljm5zy0impsigh-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/fxim00mghqsx8vwvzwljm5zy0impsigh-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/health/regenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/fxim00mghqsx8vwvzwljm5zy0impsigh-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/fxim00mghqsx8vwvzwljm5zy0impsigh-terraform-provider-ibm-0.11.0...
/nix/store/h9sj3rick5y2cg029c639adgl4p1qf18-terraform-provider-ibm-0.11.0-bin
```
