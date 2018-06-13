From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-ibm: 0.9.1 -> 0.10.0
Date: Wed, 13 Jun 2018 19:44:24 +0000
Message-ID: <41942.c397061679@nixpkgs.nixlore.dev>
In-Reply-To: <41942@nixpkgs.nixlore.dev>
References: <41942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41942#issuecomment-397061679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41942&attempt_id=98b95182-7ac6-42cd-bbb4-741db3f211c0)

Attempted: terraform-provider-ibm

Partial log (click to expand)
```
/nix/store/337xp5j3mrg853v4yxh1ri3nv6k3rynh-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/fuzz.sh: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/337xp5j3mrg853v4yxh1ri3nv6k3rynh-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/ulikunitz/xz/make-docs: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/337xp5j3mrg853v4yxh1ri3nv6k3rynh-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/337xp5j3mrg853v4yxh1ri3nv6k3rynh-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/337xp5j3mrg853v4yxh1ri3nv6k3rynh-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/337xp5j3mrg853v4yxh1ri3nv6k3rynh-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/337xp5j3mrg853v4yxh1ri3nv6k3rynh-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/health/regenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/337xp5j3mrg853v4yxh1ri3nv6k3rynh-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/channelz/regenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/337xp5j3mrg853v4yxh1ri3nv6k3rynh-terraform-provider-ibm-0.10.0...
/nix/store/691riiwszaaf0hki2a7qbiznk06shjjp-terraform-provider-ibm-0.10.0-bin
```
