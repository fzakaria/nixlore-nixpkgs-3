From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.1.3 -> 1.2.0
Date: Wed, 28 Feb 2018 02:42:22 +0000
Message-ID: <35945.c369102189@nixpkgs.nixlore.dev>
In-Reply-To: <35945@nixpkgs.nixlore.dev>
References: <35945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35945#issuecomment-369102189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35945&attempt_id=7c0a8a67-8963-4e80-a94e-28dbcdab5c6f)

Partial log (click to expand)
```
/nix/store/7vf5zv5qdhzagpbpif8vv8pi690zcq9g-packer-1.2.0/share/go/src/github.com/hashicorp/packer/scripts/vagrant-linux-unpriv-bootstrap.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/7vf5zv5qdhzagpbpif8vv8pi690zcq9g-packer-1.2.0/share/go/src/github.com/hashicorp/packer/test/fixtures/provisioner-shell/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/7vf5zv5qdhzagpbpif8vv8pi690zcq9g-packer-1.2.0/share/go/src/github.com/hashicorp/packer/vendor/github.com/ChrisTrenkamp/goxpath/coverage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/7vf5zv5qdhzagpbpif8vv8pi690zcq9g-packer-1.2.0/share/go/src/github.com/hashicorp/packer/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/7vf5zv5qdhzagpbpif8vv8pi690zcq9g-packer-1.2.0/share/go/src/github.com/hashicorp/packer/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/7vf5zv5qdhzagpbpif8vv8pi690zcq9g-packer-1.2.0/share/go/src/github.com/hashicorp/packer/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/7vf5zv5qdhzagpbpif8vv8pi690zcq9g-packer-1.2.0/share/go/src/github.com/hashicorp/packer/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/7vf5zv5qdhzagpbpif8vv8pi690zcq9g-packer-1.2.0/share/go/src/github.com/hashicorp/packer/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -e"
/nix/store/7vf5zv5qdhzagpbpif8vv8pi690zcq9g-packer-1.2.0/share/go/src/github.com/hashicorp/packer/website/scripts/deploy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/5ya4sgjqjcj65pfqk2gg29qsaj605hjr-packer-1.2.0-bin
```
