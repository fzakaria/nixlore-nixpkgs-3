From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.16.6 -> 0.17.2
Date: Sat, 10 Nov 2018 14:47:10 +0000
Message-ID: <50036.c437588832@nixpkgs.nixlore.dev>
In-Reply-To: <50036@nixpkgs.nixlore.dev>
References: <50036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50036#issuecomment-437588832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50036&attempt_id=5c232630-768e-492d-86de-c8872f82c2c4)

Attempted: terragrunt

Partial log (click to expand)
```
building '/nix/store/784lz88cxs4d5illj3h8msi11m4b91nz-terraform-provider-opsgenie-0.1.0.drv'...
building '/nix/store/w49cs3wk4if4w5pk4ldbvnkha8gg5nyq-terraform-provider-oraclepaas-1.3.2.drv'...
building '/nix/store/l1db654k6rgsfmw032p4d5i01mhs0v1n-terraform-provider-panos-1.4.1.drv'...
building '/nix/store/r5vz7v7kqpdk1vr28ksda90d88bf88db-terraform-provider-postgresql-0.1.2.drv'...
building '/nix/store/r4dhh5kyq2d0aakjfqidcahh1djinmy0-terraform-provider-profitbricks-1.4.0.drv'...
building '/nix/store/mvydrhqrvxddsndbl1vlfqp409k94l9z-terraform-provider-rabbitmq-1.0.0.drv'...
building '/nix/store/fcyznxij5z1x3sx0gnkzwf5w6hqfz205-terraform-provider-rancher-1.2.1.drv'...
building '/nix/store/3kpvi1ysvwjvnc8idnn7g7fanra680xy-terraform-provider-random-2.0.0.drv'...
building '/nix/store/9qkdksvkx75npm28z64q8fprz1lmqjy0-terraform-provider-rundeck-0.1.0.drv'...
error: unable to fork: Resource temporarily unavailable
```
