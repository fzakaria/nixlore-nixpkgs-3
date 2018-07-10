From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-ibm: 0.10.0 -> 0.11.0
Date: Tue, 10 Jul 2018 22:39:44 +0000
Message-ID: <43299.c403988497@nixpkgs.nixlore.dev>
In-Reply-To: <43299@nixpkgs.nixlore.dev>
References: <43299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43299#issuecomment-403988497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43299&attempt_id=840c2c11-f1b5-4c5d-81cd-cdaf71a3015b)

Attempted: terraform-provider-ibm

Partial log (click to expand)
```
/nix/store/qd4ll6jc2s01x9gaavp2916r4xlsi643-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/fuzz.sh: interpreter directive changed from " /bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qd4ll6jc2s01x9gaavp2916r4xlsi643-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/ulikunitz/xz/make-docs: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qd4ll6jc2s01x9gaavp2916r4xlsi643-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/qd4ll6jc2s01x9gaavp2916r4xlsi643-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/qd4ll6jc2s01x9gaavp2916r4xlsi643-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/qd4ll6jc2s01x9gaavp2916r4xlsi643-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/qd4ll6jc2s01x9gaavp2916r4xlsi643-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/health/regenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/qd4ll6jc2s01x9gaavp2916r4xlsi643-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/channelz/regenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/qd4ll6jc2s01x9gaavp2916r4xlsi643-terraform-provider-ibm-0.11.0...
/nix/store/pw2k6y43hjgisirm7ai7hvimlgzfja9d-terraform-provider-ibm-0.11.0-bin
```
