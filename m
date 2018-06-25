From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecs-agent: 1.14.0 -> 1.18.0-1
Date: Mon, 25 Jun 2018 09:14:53 +0000
Message-ID: <42359.c399885950@nixpkgs.nixlore.dev>
In-Reply-To: <42359@nixpkgs.nixlore.dev>
References: <42359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42359#issuecomment-399885950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42359&attempt_id=6235e240-9c45-45da-a3b2-9b351b526598)

Attempted: ecs-agent

Partial log (click to expand)
```
/nix/store/698lrn3cxb630jmjjglk0wgfqab7flzn-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/publishing-common.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/698lrn3cxb630jmjjglk0wgfqab7flzn-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/repoint-latest: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/698lrn3cxb630jmjjglk0wgfqab7flzn-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/setup-test-registry: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/698lrn3cxb630jmjjglk0wgfqab7flzn-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/shared_env: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/698lrn3cxb630jmjjglk0wgfqab7flzn-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/stage: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/698lrn3cxb630jmjjglk0wgfqab7flzn-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/test: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/698lrn3cxb630jmjjglk0wgfqab7flzn-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/update-version: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/698lrn3cxb630jmjjglk0wgfqab7flzn-amazon-ecs-agent-1.18.0...
cannot find section .dynamic
/nix/store/d6qf5m91x1167v6185xha42m0fq2vvbm-amazon-ecs-agent-1.18.0-bin
```
