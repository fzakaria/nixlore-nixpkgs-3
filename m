From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: bundle kvm2 driver
Date: Thu, 07 Jun 2018 20:52:13 +0000
Message-ID: <41644.c395560916@nixpkgs.nixlore.dev>
In-Reply-To: <41644@nixpkgs.nixlore.dev>
References: <41644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41644#issuecomment-395560916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41644&attempt_id=0d955922-9f70-4387-abfe-40f940c04e22)

Attempted: minikube

Partial log (click to expand)
```
/nix/store/xdda2w59yhhx0s5052kcf8hjbj1l7bdj-minikube-0.27.0/share/go/src/k8s.io/minikube/vendor/k8s.io/apiserver/pkg/util/webhook/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/xdda2w59yhhx0s5052kcf8hjbj1l7bdj-minikube-0.27.0/share/go/src/k8s.io/minikube/vendor/k8s.io/apiserver/plugin/pkg/authorizer/webhook/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/xdda2w59yhhx0s5052kcf8hjbj1l7bdj-minikube-0.27.0/share/go/src/k8s.io/minikube/vendor/k8s.io/kubernetes/plugin/pkg/admission/imagepolicy/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/xdda2w59yhhx0s5052kcf8hjbj1l7bdj-minikube-0.27.0/share/go/src/k8s.io/minikube/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/xdda2w59yhhx0s5052kcf8hjbj1l7bdj-minikube-0.27.0/share/go/src/k8s.io/minikube/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/xdda2w59yhhx0s5052kcf8hjbj1l7bdj-minikube-0.27.0/share/go/src/k8s.io/minikube/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/xdda2w59yhhx0s5052kcf8hjbj1l7bdj-minikube-0.27.0/share/go/src/k8s.io/minikube/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/xdda2w59yhhx0s5052kcf8hjbj1l7bdj-minikube-0.27.0/share/go/src/k8s.io/minikube/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/xdda2w59yhhx0s5052kcf8hjbj1l7bdj-minikube-0.27.0...
/nix/store/bna9khdasr3pfxnrqq8l1pqhwm3jm85h-minikube-0.27.0-bin
```
