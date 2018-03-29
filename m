From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: build manpage
Date: Thu, 29 Mar 2018 16:24:18 +0000
Message-ID: <38049.c377291357@nixpkgs.nixlore.dev>
In-Reply-To: <38049@nixpkgs.nixlore.dev>
References: <38049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38049#issuecomment-377291357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38049&attempt_id=6eda79bf-7787-4426-b112-37d31b14bf12)

Attempted: skopeo

Partial log (click to expand)
```
/nix/store/kplbv816yis297xi6yjzsmvq2wbd4zdm-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/libdm_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/kplbv816yis297xi6yjzsmvq2wbd4zdm-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/kplbv816yis297xi6yjzsmvq2wbd4zdm-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/test-integration: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/kplbv816yis297xi6yjzsmvq2wbd4zdm-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-git-marks: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/kplbv816yis297xi6yjzsmvq2wbd4zdm-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-gofmt: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/kplbv816yis297xi6yjzsmvq2wbd4zdm-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-lint: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/kplbv816yis297xi6yjzsmvq2wbd4zdm-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-vet: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/kplbv816yis297xi6yjzsmvq2wbd4zdm-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/travis_osx.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/kplbv816yis297xi6yjzsmvq2wbd4zdm-skopeo-0.1.29...
/nix/store/qpgs34za1w7gw6k873l8kxkj65y0flnz-skopeo-0.1.29-bin
```
