From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c14: 2017-05-15 -> 0.3
Date: Sat, 14 Apr 2018 07:27:13 +0000
Message-ID: <38905.c381310169@nixpkgs.nixlore.dev>
In-Reply-To: <38905@nixpkgs.nixlore.dev>
References: <38905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38905#issuecomment-381310169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38905&attempt_id=730fea94-61ad-4cad-9815-5246f984bb36)

Attempted: c14

Partial log (click to expand)
```
/nix/store/1xlz70cyc1zgvw6p8ylqpjjpd879rjpx-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/docker/docker/vendor/src/github.com/docker/distribution/coverpkg.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/1xlz70cyc1zgvw6p8ylqpjjpd879rjpx-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/docker/docker/vendor/src/github.com/docker/notary/coverpkg.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/1xlz70cyc1zgvw6p8ylqpjjpd879rjpx-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/docker/docker/integration-cli/fixtures/auth/docker-credential-shell-test: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/1xlz70cyc1zgvw6p8ylqpjjpd879rjpx-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/1xlz70cyc1zgvw6p8ylqpjjpd879rjpx-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/1xlz70cyc1zgvw6p8ylqpjjpd879rjpx-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/1xlz70cyc1zgvw6p8ylqpjjpd879rjpx-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/1xlz70cyc1zgvw6p8ylqpjjpd879rjpx-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/1xlz70cyc1zgvw6p8ylqpjjpd879rjpx-c14-cli-0.3...
/nix/store/q82b22za5r5n3j5bfrshfd4nz1r38fx0-c14-cli-0.3-bin
```
