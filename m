From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minikube fixes and hyperkit driver
Date: Sat, 19 May 2018 02:48:35 +0000
Message-ID: <40188.c390373170@nixpkgs.nixlore.dev>
In-Reply-To: <40188@nixpkgs.nixlore.dev>
References: <40188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40188#issuecomment-390373170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40188&attempt_id=e5fcf16f-77f4-46de-8a27-c91413cca688)

Attempted: minikube

Partial log (click to expand)
```
/nix/store/r67ln5j14nrjsqx9fzxdfvyrc47c6kg0-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/r67ln5j14nrjsqx9fzxdfvyrc47c6kg0-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/r67ln5j14nrjsqx9fzxdfvyrc47c6kg0-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/r67ln5j14nrjsqx9fzxdfvyrc47c6kg0-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/r67ln5j14nrjsqx9fzxdfvyrc47c6kg0-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/r67ln5j14nrjsqx9fzxdfvyrc47c6kg0-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/k8s.io/kubernetes/plugin/pkg/admission/imagepolicy/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/r67ln5j14nrjsqx9fzxdfvyrc47c6kg0-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/k8s.io/apiserver/pkg/util/webhook/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/r67ln5j14nrjsqx9fzxdfvyrc47c6kg0-minikube-0.26.1/share/go/src/k8s.io/minikube/vendor/k8s.io/apiserver/plugin/pkg/authorizer/webhook/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/r67ln5j14nrjsqx9fzxdfvyrc47c6kg0-minikube-0.26.1...
/nix/store/4pigv2jbmkwfd7pmh7qxkgw38v37pc0h-minikube-0.26.1-bin
```
