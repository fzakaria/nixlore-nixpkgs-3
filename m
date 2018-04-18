From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.3.0 -> 1.4.0
Date: Wed, 18 Apr 2018 10:02:10 +0000
Message-ID: <39100.c382334347@nixpkgs.nixlore.dev>
In-Reply-To: <39100@nixpkgs.nixlore.dev>
References: <39100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39100#issuecomment-382334347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39100&attempt_id=0c46ee1e-4c7c-4c89-9611-f3cc8fafad7a)

Attempted: hcloud

Partial log (click to expand)
```
/nix/store/fnh4fzqngxwyk5gq7p1386chhx75w6a3-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/vendor/github.com/spf13/pflag/verify/gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/fnh4fzqngxwyk5gq7p1386chhx75w6a3-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/vendor/github.com/spf13/pflag/verify/all.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/fnh4fzqngxwyk5gq7p1386chhx75w6a3-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/vendor/github.com/spf13/pflag/verify/golint.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/fnh4fzqngxwyk5gq7p1386chhx75w6a3-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/script/build.bash: interpreter directive changed from "/bin/bash -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -e"
/nix/store/fnh4fzqngxwyk5gq7p1386chhx75w6a3-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/script/packageall.bash: interpreter directive changed from "/bin/bash -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -e"
/nix/store/fnh4fzqngxwyk5gq7p1386chhx75w6a3-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/script/git-version.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/fnh4fzqngxwyk5gq7p1386chhx75w6a3-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/script/package.bash: interpreter directive changed from "/bin/bash -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -e"
/nix/store/fnh4fzqngxwyk5gq7p1386chhx75w6a3-hcloud-1.4.0/share/go/src/github.com/hetznercloud/cli/script/publish.bash: interpreter directive changed from "/bin/bash -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/fnh4fzqngxwyk5gq7p1386chhx75w6a3-hcloud-1.4.0...
/nix/store/wbp4c0zj1bw600x99bl2yk41alajwd1a-hcloud-1.4.0-bin
```
