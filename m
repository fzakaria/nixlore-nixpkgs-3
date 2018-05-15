From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: 1.8.1 -> 1.9.0
Date: Tue, 15 May 2018 13:36:08 +0000
Message-ID: <40513.c389168896@nixpkgs.nixlore.dev>
In-Reply-To: <40513@nixpkgs.nixlore.dev>
References: <40513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40513#issuecomment-389168896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40513&attempt_id=d61c249e-635e-4b34-a8d2-0e4fc0d6ae5f)

Attempted: kops

Partial log (click to expand)
```
/nix/store/xij4p7d7qrgjrn8v1hnjaknagkic2cjz-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/docker/docker/hack/generate-authors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/xij4p7d7qrgjrn8v1hnjaknagkic2cjz-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/grpc-ecosystem/go-grpc-prometheus/test_all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/xij4p7d7qrgjrn8v1hnjaknagkic2cjz-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -e"
/nix/store/xij4p7d7qrgjrn8v1hnjaknagkic2cjz-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/json-iterator/go/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/xij4p7d7qrgjrn8v1hnjaknagkic2cjz-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/weaveworks/mesh/lint: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/xij4p7d7qrgjrn8v1hnjaknagkic2cjz-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/xij4p7d7qrgjrn8v1hnjaknagkic2cjz-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/xij4p7d7qrgjrn8v1hnjaknagkic2cjz-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/vmware/govmomi/scripts/license.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/xij4p7d7qrgjrn8v1hnjaknagkic2cjz-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/vmware/govmomi/scripts/contributors.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -e"
/nix/store/nc6zq67xrbi37f71am4zix3axr0p60sh-kops-1.9.0-bin
```
