From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minikube fixes and hyperkit driver
Date: Sat, 19 May 2018 02:48:56 +0000
Message-ID: <40188.c390373195@nixpkgs.nixlore.dev>
In-Reply-To: <40188@nixpkgs.nixlore.dev>
References: <40188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40188#issuecomment-390373195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40188&attempt_id=7413864d-fab7-45a1-9f55-90fac6a2e64b)

Attempted: minikube

Partial log (click to expand)
```
/nix/store/gii788kf1f989a837c7zjjwlai141kcf-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/gii788kf1f989a837c7zjjwlai141kcf-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/gii788kf1f989a837c7zjjwlai141kcf-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/gii788kf1f989a837c7zjjwlai141kcf-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/gii788kf1f989a837c7zjjwlai141kcf-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/gii788kf1f989a837c7zjjwlai141kcf-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/gii788kf1f989a837c7zjjwlai141kcf-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/k8s.io/apiserver/pkg/util/webhook/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/gii788kf1f989a837c7zjjwlai141kcf-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/k8s.io/apiserver/plugin/pkg/authorizer/webhook/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/gii788kf1f989a837c7zjjwlai141kcf-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/k8s.io/kubernetes/plugin/pkg/admission/imagepolicy/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/yaiqslgsaf6c5nfgy50dr15pmyqmxg9r-minikube-0.26.1-bin
```
