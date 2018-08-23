From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 0.4.0 -> 1.1.0
Date: Thu, 23 Aug 2018 19:31:38 +0000
Message-ID: <45511.c415543180@nixpkgs.nixlore.dev>
In-Reply-To: <45511@nixpkgs.nixlore.dev>
References: <45511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45511#issuecomment-415543180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45511&attempt_id=b0ed8c5c-bf73-4f2f-a249-f62338a2b921)

Attempted: bats

Partial log (click to expand)
```
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/2gprvix5q9fkhdr4whn9w9is61n5zbs8-bats-1.1.0/libexec  /nix/store/2gprvix5q9fkhdr4whn9w9is61n5zbs8-bats-1.1.0/bin
patching script interpreter paths in /nix/store/2gprvix5q9fkhdr4whn9w9is61n5zbs8-bats-1.1.0
/nix/store/2gprvix5q9fkhdr4whn9w9is61n5zbs8-bats-1.1.0/libexec/bats-core/bats-exec-test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/2gprvix5q9fkhdr4whn9w9is61n5zbs8-bats-1.1.0/libexec/bats-core/bats: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/2gprvix5q9fkhdr4whn9w9is61n5zbs8-bats-1.1.0/libexec/bats-core/bats-exec-suite: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/2gprvix5q9fkhdr4whn9w9is61n5zbs8-bats-1.1.0/libexec/bats-core/bats-format-tap-stream: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/2gprvix5q9fkhdr4whn9w9is61n5zbs8-bats-1.1.0/libexec/bats-core/bats-preprocess: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/2gprvix5q9fkhdr4whn9w9is61n5zbs8-bats-1.1.0/bin/bats: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/2gprvix5q9fkhdr4whn9w9is61n5zbs8-bats-1.1.0...
/nix/store/2gprvix5q9fkhdr4whn9w9is61n5zbs8-bats-1.1.0
```
