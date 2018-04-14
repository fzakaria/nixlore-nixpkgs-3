From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c14: 2017-05-15 -> 0.3
Date: Sat, 14 Apr 2018 07:35:11 +0000
Message-ID: <38905.c381310626@nixpkgs.nixlore.dev>
In-Reply-To: <38905@nixpkgs.nixlore.dev>
References: <38905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38905#issuecomment-381310626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38905&attempt_id=f950fbb2-a296-46ec-ae9c-d566ef3089e5)

Attempted: c14

Partial log (click to expand)
```
/nix/store/msl0rkqnafyk01lkmrqxab38ncsfk9q9-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/docker/docker/vendor/src/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/msl0rkqnafyk01lkmrqxab38ncsfk9q9-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/docker/docker/vendor/src/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/msl0rkqnafyk01lkmrqxab38ncsfk9q9-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/docker/docker/vendor/src/github.com/kr/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/msl0rkqnafyk01lkmrqxab38ncsfk9q9-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -e"
/nix/store/msl0rkqnafyk01lkmrqxab38ncsfk9q9-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/opencontainers/runc/man/md2man-all.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/msl0rkqnafyk01lkmrqxab38ncsfk9q9-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/opencontainers/runc/script/validate-shfmt: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/msl0rkqnafyk01lkmrqxab38ncsfk9q9-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/opencontainers/runc/script/validate-gofmt: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/msl0rkqnafyk01lkmrqxab38ncsfk9q9-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/opencontainers/runc/script/tmpmount: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/msl0rkqnafyk01lkmrqxab38ncsfk9q9-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/opencontainers/runc/script/check-config.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/4am3qximf83wxqc8i60qjv4y9jc8xa9h-c14-cli-0.3-bin
```
