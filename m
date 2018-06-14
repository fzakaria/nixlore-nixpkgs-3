From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skydive: init at 0.17.0
Date: Thu, 14 Jun 2018 13:59:42 +0000
Message-ID: <42010.c397305938@nixpkgs.nixlore.dev>
In-Reply-To: <42010@nixpkgs.nixlore.dev>
References: <42010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42010#issuecomment-397305938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42010&attempt_id=9732beb9-df02-45f9-bead-4e944a967b1b)

Attempted: skydive

Partial log (click to expand)
```
/nix/store/wbh5zggfwrhq1ikhg87ffiivr4i9kkhg-skydive-0.17.0/share/go/src/github.com/skydive-project/skydive/scripts/ci/install-go-deps.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/wbh5zggfwrhq1ikhg87ffiivr4i9kkhg-skydive-0.17.0/share/go/src/github.com/skydive-project/skydive/scripts/topology.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/wbh5zggfwrhq1ikhg87ffiivr4i9kkhg-skydive-0.17.0/share/go/src/github.com/skydive-project/skydive/scripts/scale.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/wbh5zggfwrhq1ikhg87ffiivr4i9kkhg-skydive-0.17.0/share/go/src/github.com/skydive-project/skydive/scripts/simple.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/wbh5zggfwrhq1ikhg87ffiivr4i9kkhg-skydive-0.17.0/share/go/src/github.com/skydive-project/skydive/scripts/tunnel.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/wbh5zggfwrhq1ikhg87ffiivr4i9kkhg-skydive-0.17.0/share/go/src/github.com/skydive-project/skydive/contrib/packaging/rpm/generate-skydive-bootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/wbh5zggfwrhq1ikhg87ffiivr4i9kkhg-skydive-0.17.0/share/go/src/github.com/skydive-project/skydive/coverage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/wbh5zggfwrhq1ikhg87ffiivr4i9kkhg-skydive-0.17.0/share/go/src/github.com/skydive-project/skydive/devstack/plugin.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/wbh5zggfwrhq1ikhg87ffiivr4i9kkhg-skydive-0.17.0...
/nix/store/5d8cd5cyp474cqzi9mj9za0f8ngb78y1-skydive-0.17.0-bin
```
