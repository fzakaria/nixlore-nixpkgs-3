From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctl: 1.5.0 -> 1.7.2
Date: Sat, 17 Mar 2018 19:27:18 +0000
Message-ID: <36801.c373946304@nixpkgs.nixlore.dev>
In-Reply-To: <36801@nixpkgs.nixlore.dev>
References: <36801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36801#issuecomment-373946304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36801&attempt_id=fde2eb5e-1917-4171-a3f8-97c2bec0560f)

Attempted: doctl

Partial log (click to expand)
```
/nix/store/inz27h5ynmf1vz7zzj7g2mn41my69z7s-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/github.com/spf13/pflag/verify/gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/inz27h5ynmf1vz7zzj7g2mn41my69z7s-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/github.com/spf13/pflag/verify/golint.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/inz27h5ynmf1vz7zzj7g2mn41my69z7s-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/inz27h5ynmf1vz7zzj7g2mn41my69z7s-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/inz27h5ynmf1vz7zzj7g2mn41my69z7s-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/inz27h5ynmf1vz7zzj7g2mn41my69z7s-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/inz27h5ynmf1vz7zzj7g2mn41my69z7s-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/inz27h5ynmf1vz7zzj7g2mn41my69z7s-doctl-1.7.2/share/go/src/github.com/digitalocean/doctl/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/inz27h5ynmf1vz7zzj7g2mn41my69z7s-doctl-1.7.2...
/nix/store/4w9f63vwamc8znrhlv5crw156c4vhl5f-doctl-1.7.2-bin
```
