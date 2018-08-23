From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 0.4.0 -> 1.1.0
Date: Thu, 23 Aug 2018 19:31:31 +0000
Message-ID: <45511.c415543143@nixpkgs.nixlore.dev>
In-Reply-To: <45511@nixpkgs.nixlore.dev>
References: <45511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45511#issuecomment-415543143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45511&attempt_id=4ff244dd-eb3e-4f00-8c08-a2359767e95d)

Attempted: bats

Partial log (click to expand)
```
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/f92h4wlgbqnwlif78303xj5r69k8pqhr-bats-1.1.0/libexec  /nix/store/f92h4wlgbqnwlif78303xj5r69k8pqhr-bats-1.1.0/bin
patching script interpreter paths in /nix/store/f92h4wlgbqnwlif78303xj5r69k8pqhr-bats-1.1.0
/nix/store/f92h4wlgbqnwlif78303xj5r69k8pqhr-bats-1.1.0/libexec/bats-core/bats-preprocess: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/bash"
/nix/store/f92h4wlgbqnwlif78303xj5r69k8pqhr-bats-1.1.0/libexec/bats-core/bats-format-tap-stream: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/bash"
/nix/store/f92h4wlgbqnwlif78303xj5r69k8pqhr-bats-1.1.0/libexec/bats-core/bats-exec-test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/bash"
/nix/store/f92h4wlgbqnwlif78303xj5r69k8pqhr-bats-1.1.0/libexec/bats-core/bats-exec-suite: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/bash"
/nix/store/f92h4wlgbqnwlif78303xj5r69k8pqhr-bats-1.1.0/libexec/bats-core/bats: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/bash"
/nix/store/f92h4wlgbqnwlif78303xj5r69k8pqhr-bats-1.1.0/bin/bats: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/f92h4wlgbqnwlif78303xj5r69k8pqhr-bats-1.1.0...
/nix/store/f92h4wlgbqnwlif78303xj5r69k8pqhr-bats-1.1.0
```
