From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.4.0 -> 1.5.0
Date: Sun, 24 Jun 2018 18:21:11 +0000
Message-ID: <42500.c399776524@nixpkgs.nixlore.dev>
In-Reply-To: <42500@nixpkgs.nixlore.dev>
References: <42500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42500#issuecomment-399776524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42500&attempt_id=934fb5d7-48fd-4af8-bbc6-446c9b4b839d)

Attempted: hcloud

Partial log (click to expand)
```
/nix/store/p5lf2bfwz643vs1h7iyiqhqvh6bwhnzb-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/vendor/github.com/spf13/pflag/verify/all.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/p5lf2bfwz643vs1h7iyiqhqvh6bwhnzb-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/vendor/github.com/spf13/pflag/verify/gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/p5lf2bfwz643vs1h7iyiqhqvh6bwhnzb-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/vendor/github.com/hetznercloud/hcloud-go/script/checkall.bash: interpreter directive changed from "/bin/bash -e" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -e"
/nix/store/p5lf2bfwz643vs1h7iyiqhqvh6bwhnzb-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/script/git-version.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/p5lf2bfwz643vs1h7iyiqhqvh6bwhnzb-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/script/package.bash: interpreter directive changed from "/bin/bash -e" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -e"
/nix/store/p5lf2bfwz643vs1h7iyiqhqvh6bwhnzb-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/script/build.bash: interpreter directive changed from "/bin/bash -e" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -e"
/nix/store/p5lf2bfwz643vs1h7iyiqhqvh6bwhnzb-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/script/publish.bash: interpreter directive changed from "/bin/bash -e" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -e"
/nix/store/p5lf2bfwz643vs1h7iyiqhqvh6bwhnzb-hcloud-1.5.0/share/go/src/github.com/hetznercloud/cli/script/packageall.bash: interpreter directive changed from "/bin/bash -e" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -e"
checking for references to /build in /nix/store/p5lf2bfwz643vs1h7iyiqhqvh6bwhnzb-hcloud-1.5.0...
/nix/store/hdkpxlrhp9aampjp1m00sh5maf58yp31-hcloud-1.5.0-bin
```
