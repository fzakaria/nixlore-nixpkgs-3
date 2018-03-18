From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctl: 1.5.0 -> 1.7.2
Date: Sun, 18 Mar 2018 01:27:16 +0000
Message-ID: <36801.c373965643@nixpkgs.nixlore.dev>
In-Reply-To: <36801@nixpkgs.nixlore.dev>
References: <36801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36801#issuecomment-373965643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36801&attempt_id=5955a3fd-f43d-4328-a2f7-16068f239810)

Attempted: doctl

Partial log (click to expand)
```
/nix/store/a8yxx8hphrp3bqvvglmk20k878h26gza-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/a8yxx8hphrp3bqvvglmk20k878h26gza-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/a8yxx8hphrp3bqvvglmk20k878h26gza-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/a8yxx8hphrp3bqvvglmk20k878h26gza-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -e"
/nix/store/a8yxx8hphrp3bqvvglmk20k878h26gza-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/github.com/spf13/pflag/verify/gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/a8yxx8hphrp3bqvvglmk20k878h26gza-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/github.com/spf13/pflag/verify/all.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/a8yxx8hphrp3bqvvglmk20k878h26gza-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/github.com/spf13/pflag/verify/golint.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/a8yxx8hphrp3bqvvglmk20k878h26gza-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/github.com/golang/protobuf/types/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/a8yxx8hphrp3bqvvglmk20k878h26gza-doctl-1.7.2...
/nix/store/w4qqpznpzm4kd2njwpgbvp37hqbnz9z7-doctl-1.7.2-bin
```
