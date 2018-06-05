From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-machine-kvm2: init at 0.27.0
Date: Tue, 05 Jun 2018 21:49:10 +0000
Message-ID: <41498.c394871814@nixpkgs.nixlore.dev>
In-Reply-To: <41498@nixpkgs.nixlore.dev>
References: <41498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41498#issuecomment-394871814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41498&attempt_id=98c1c315-5a44-4cab-9cdc-b25c97234b11)

Attempted: docker-machine-kvm2

Partial log (click to expand)
```
/nix/store/kd9azcd3r43383cdprga0vwwg40ql80m-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/kd9azcd3r43383cdprga0vwwg40ql80m-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/kd9azcd3r43383cdprga0vwwg40ql80m-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/kd9azcd3r43383cdprga0vwwg40ql80m-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/kd9azcd3r43383cdprga0vwwg40ql80m-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/kd9azcd3r43383cdprga0vwwg40ql80m-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/vendor/k8s.io/apiserver/pkg/util/webhook/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/kd9azcd3r43383cdprga0vwwg40ql80m-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/vendor/k8s.io/apiserver/plugin/pkg/authorizer/webhook/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/kd9azcd3r43383cdprga0vwwg40ql80m-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/vendor/k8s.io/kubernetes/plugin/pkg/admission/imagepolicy/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/kd9azcd3r43383cdprga0vwwg40ql80m-docker-machine-kvm2-0.27.0...
/nix/store/d4y2ag4wk51mrq0dwfmyd1v1qxz5dijy-docker-machine-kvm2-0.27.0-bin
```
