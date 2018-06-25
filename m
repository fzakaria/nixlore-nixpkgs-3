From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecs-agent: 1.14.0 -> 1.18.0-1
Date: Mon, 25 Jun 2018 09:14:46 +0000
Message-ID: <42359.c399885910@nixpkgs.nixlore.dev>
In-Reply-To: <42359@nixpkgs.nixlore.dev>
References: <42359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42359#issuecomment-399885910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42359&attempt_id=128a6e56-4aa4-4d16-86e1-666f005d74f4)

Attempted: ecs-agent

Partial log (click to expand)
```
/nix/store/6f74r3vlzr794hlfa1i3pp420d46x38z-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/gogenerate: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/6f74r3vlzr794hlfa1i3pp420d46x38z-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/create-amazon-ecs-scratch: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/6f74r3vlzr794hlfa1i3pp420d46x38z-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/shared_env: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/6f74r3vlzr794hlfa1i3pp420d46x38z-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/generate/mockgen.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/6f74r3vlzr794hlfa1i3pp420d46x38z-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/stage: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/6f74r3vlzr794hlfa1i3pp420d46x38z-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/setup-test-registry: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/6f74r3vlzr794hlfa1i3pp420d46x38z-amazon-ecs-agent-1.18.0/share/go/src/github.com/aws/amazon-ecs-agent/scripts/update-version: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/6f74r3vlzr794hlfa1i3pp420d46x38z-amazon-ecs-agent-1.18.0...
cannot find section .dynamic
/nix/store/pj3dn5wff2yzzmji369gj8k6ly0lvxq9-amazon-ecs-agent-1.18.0-bin
```
