From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-nixos: init at 0.0.1
Date: Thu, 08 Mar 2018 22:00:33 +0000
Message-ID: <36569.c371639228@nixpkgs.nixlore.dev>
In-Reply-To: <36569@nixpkgs.nixlore.dev>
References: <36569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36569#issuecomment-371639228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36569&attempt_id=ae8716d9-7c56-4b68-8bda-49a56844c990)

Partial log (click to expand)
```
/nix/store/9v44f7qc65xbngsba7hcg2q2dvxcaabq-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/scripts/errcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9v44f7qc65xbngsba7hcg2q2dvxcaabq-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/scripts/changelog-links.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9v44f7qc65xbngsba7hcg2q2dvxcaabq-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/scripts/gogetcookie.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9v44f7qc65xbngsba7hcg2q2dvxcaabq-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/scripts/gofmtcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9v44f7qc65xbngsba7hcg2q2dvxcaabq-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/vendor/github.com/fsouza/go-dockerclient/travis-scripts/install.bash: interpreter directive changed from "/bin/bash -x" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -x"
/nix/store/9v44f7qc65xbngsba7hcg2q2dvxcaabq-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/vendor/github.com/fsouza/go-dockerclient/travis-scripts/run-tests.bash: interpreter directive changed from "/bin/bash -ex" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -ex"
/nix/store/9v44f7qc65xbngsba7hcg2q2dvxcaabq-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/vendor/github.com/fsouza/go-dockerclient/external/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/9v44f7qc65xbngsba7hcg2q2dvxcaabq-terraform-provider-nixos-0.0.1/share/go/src/github.com/tweag/terraform-provider-nixos/vendor/github.com/fsouza/go-dockerclient/external/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-terraform-provider-nixos-0.0.1.drv-0 in /nix/store/9v44f7qc65xbngsba7hcg2q2dvxcaabq-terraform-provider-nixos-0.0.1...
/nix/store/rw3qvfxwwm2rcwp47a32gf79rcki9b95-terraform-provider-nixos-0.0.1-bin
```
