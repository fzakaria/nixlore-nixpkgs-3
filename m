From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-ibm: 0.10.0 -> 0.11.0
Date: Tue, 10 Jul 2018 22:42:26 +0000
Message-ID: <43299.c403989019@nixpkgs.nixlore.dev>
In-Reply-To: <43299@nixpkgs.nixlore.dev>
References: <43299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43299#issuecomment-403989019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43299&attempt_id=fda74386-b2fb-431c-afa1-6976d4946ebf)

Attempted: terraform-provider-ibm

Partial log (click to expand)
```
/nix/store/rahyjr33fn7gc4db5ic33sp88h60vkyz-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/rahyjr33fn7gc4db5ic33sp88h60vkyz-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/posener/complete/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/rahyjr33fn7gc4db5ic33sp88h60vkyz-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/ulikunitz/xz/make-docs: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/rahyjr33fn7gc4db5ic33sp88h60vkyz-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/rahyjr33fn7gc4db5ic33sp88h60vkyz-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/rahyjr33fn7gc4db5ic33sp88h60vkyz-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/channelz/regenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/rahyjr33fn7gc4db5ic33sp88h60vkyz-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/rahyjr33fn7gc4db5ic33sp88h60vkyz-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/health/regenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/rahyjr33fn7gc4db5ic33sp88h60vkyz-terraform-provider-ibm-0.11.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/ihby6w1lji927960hyfsrm7zzdx1631r-terraform-provider-ibm-0.11.0-bin
```
