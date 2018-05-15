From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: 1.8.1 -> 1.9.0
Date: Tue, 15 May 2018 13:52:49 +0000
Message-ID: <40513.c389174614@nixpkgs.nixlore.dev>
In-Reply-To: <40513@nixpkgs.nixlore.dev>
References: <40513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40513#issuecomment-389174614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40513&attempt_id=3a7ca73d-3b68-4007-94c0-64a56afe4f14)

Attempted: kops

Partial log (click to expand)
```
/nix/store/grby7krhiyxyqxa52wh603asqj01zppi-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/grby7krhiyxyqxa52wh603asqj01zppi-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/grby7krhiyxyqxa52wh603asqj01zppi-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/grby7krhiyxyqxa52wh603asqj01zppi-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/vmware/govmomi/scripts/contributors.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash -e"
/nix/store/grby7krhiyxyqxa52wh603asqj01zppi-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/vmware/govmomi/scripts/license.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/grby7krhiyxyqxa52wh603asqj01zppi-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/weaveworks/mesh/lint: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/grby7krhiyxyqxa52wh603asqj01zppi-kops-1.9.0/share/go/src/k8s.io/kops/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/grby7krhiyxyqxa52wh603asqj01zppi-kops-1.9.0/share/go/src/k8s.io/kops/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/grby7krhiyxyqxa52wh603asqj01zppi-kops-1.9.0...
/nix/store/qz1qr8p3f79lkqgrl3hl9wcqp04la4ia-kops-1.9.0-bin
```
