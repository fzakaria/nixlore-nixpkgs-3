From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-machine: 0.13.0 -> 0.14.0
Date: Sun, 18 Mar 2018 01:29:05 +0000
Message-ID: <36803.c373965706@nixpkgs.nixlore.dev>
In-Reply-To: <36803@nixpkgs.nixlore.dev>
References: <36803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36803#issuecomment-373965706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36803&attempt_id=49af3e41-6212-40ee-b4da-a417595cb7d3)

Attempted: docker-machine

Partial log (click to expand)
```
/nix/store/zh9v4ka1j1n82lwqsi9zfycn2fsqh7jj-machine-0.14.0/share/go/src/github.com/docker/machine/script/build_in_container.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/zh9v4ka1j1n82lwqsi9zfycn2fsqh7jj-machine-0.14.0/share/go/src/github.com/docker/machine/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/zh9v4ka1j1n82lwqsi9zfycn2fsqh7jj-machine-0.14.0/share/go/src/github.com/docker/machine/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/zh9v4ka1j1n82lwqsi9zfycn2fsqh7jj-machine-0.14.0/share/go/src/github.com/docker/machine/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -e"
/nix/store/zh9v4ka1j1n82lwqsi9zfycn2fsqh7jj-machine-0.14.0/share/go/src/github.com/docker/machine/vendor/github.com/docker/docker/hack/generate-authors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/zh9v4ka1j1n82lwqsi9zfycn2fsqh7jj-machine-0.14.0/share/go/src/github.com/docker/machine/vendor/github.com/vmware/govmomi/scripts/contributors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/zh9v4ka1j1n82lwqsi9zfycn2fsqh7jj-machine-0.14.0/share/go/src/github.com/docker/machine/vendor/github.com/vmware/govmomi/scripts/license.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/zh9v4ka1j1n82lwqsi9zfycn2fsqh7jj-machine-0.14.0/share/go/src/github.com/docker/machine/test/integration/run-bats.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/zh9v4ka1j1n82lwqsi9zfycn2fsqh7jj-machine-0.14.0...
/nix/store/599gxgjw03qvgixlr6xaxb3k666x0nwz-machine-0.14.0-bin
```
