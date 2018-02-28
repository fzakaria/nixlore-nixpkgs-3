From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.1.3 -> 1.2.0
Date: Wed, 28 Feb 2018 10:10:39 +0000
Message-ID: <35945.c369191175@nixpkgs.nixlore.dev>
In-Reply-To: <35945@nixpkgs.nixlore.dev>
References: <35945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35945#issuecomment-369191175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35945&attempt_id=824e0fcb-55fe-4f65-a8c6-c6c8b7e72580)

Partial log (click to expand)
```
/nix/store/4p8bha40zapw524rlgnqk4ickynklwy6-packer-1.2.0/share/go/src/github.com/hashicorp/packer/test/fixtures/provisioner-shell/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/4p8bha40zapw524rlgnqk4ickynklwy6-packer-1.2.0/share/go/src/github.com/hashicorp/packer/vendor/github.com/ChrisTrenkamp/goxpath/coverage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/4p8bha40zapw524rlgnqk4ickynklwy6-packer-1.2.0/share/go/src/github.com/hashicorp/packer/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/4p8bha40zapw524rlgnqk4ickynklwy6-packer-1.2.0/share/go/src/github.com/hashicorp/packer/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/4p8bha40zapw524rlgnqk4ickynklwy6-packer-1.2.0/share/go/src/github.com/hashicorp/packer/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/4p8bha40zapw524rlgnqk4ickynklwy6-packer-1.2.0/share/go/src/github.com/hashicorp/packer/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/4p8bha40zapw524rlgnqk4ickynklwy6-packer-1.2.0/share/go/src/github.com/hashicorp/packer/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash -e"
/nix/store/4p8bha40zapw524rlgnqk4ickynklwy6-packer-1.2.0/share/go/src/github.com/hashicorp/packer/website/scripts/deploy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/4p8bha40zapw524rlgnqk4ickynklwy6-packer-1.2.0...
/nix/store/921vnph7x18phvz4p3118yf3r2aihsj0-packer-1.2.0-bin
```
