From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vale: init at 0.10.1
Date: Sun, 11 Mar 2018 13:35:17 +0000
Message-ID: <36775.c372116049@nixpkgs.nixlore.dev>
In-Reply-To: <36775@nixpkgs.nixlore.dev>
References: <36775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36775#issuecomment-372116049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36775&attempt_id=0f73443d-a344-4697-a384-d7ef777ec797)

Partial log (click to expand)
```
/nix/store/x2zc57cyy6axwz83rfsja1272w95sl7j-vale-0.10.1/share/go/src/github.com/ValeLint/vale/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/x2zc57cyy6axwz83rfsja1272w95sl7j-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/github.com/gobwas/glob/bench.sh: interpreter directive changed from " /bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/x2zc57cyy6axwz83rfsja1272w95sl7j-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/github.com/jdkato/regexp/export.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/x2zc57cyy6axwz83rfsja1272w95sl7j-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/x2zc57cyy6axwz83rfsja1272w95sl7j-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/x2zc57cyy6axwz83rfsja1272w95sl7j-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/x2zc57cyy6axwz83rfsja1272w95sl7j-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/x2zc57cyy6axwz83rfsja1272w95sl7j-vale-0.10.1/share/go/src/github.com/ValeLint/vale/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-vale-0.10.1.drv-0 in /nix/store/x2zc57cyy6axwz83rfsja1272w95sl7j-vale-0.10.1...
/nix/store/90c20shhbyii6r5wm94gnkzwzn6dda42-vale-0.10.1-bin
```
