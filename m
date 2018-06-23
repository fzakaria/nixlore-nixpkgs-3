From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: bundle kvm2 driver
Date: Sat, 23 Jun 2018 23:40:47 +0000
Message-ID: <41644.c399717742@nixpkgs.nixlore.dev>
In-Reply-To: <41644@nixpkgs.nixlore.dev>
References: <41644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41644#issuecomment-399717742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41644&attempt_id=7c7d13eb-b11f-41ae-889b-4056f07b0dc9)

Attempted: minikube

Partial log (click to expand)
```
/nix/store/10qpy9h76viql1744dacngh85qa1qcmv-minikube-0.27.0/share/go/src/k8s.io/minikube/hack/jenkins/minikube_set_pending.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/10qpy9h76viql1744dacngh85qa1qcmv-minikube-0.27.0/share/go/src/k8s.io/minikube/hack/jenkins/osx_integration_tests_hyperkit.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/10qpy9h76viql1744dacngh85qa1qcmv-minikube-0.27.0/share/go/src/k8s.io/minikube/hack/jenkins/release_build_and_upload.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/10qpy9h76viql1744dacngh85qa1qcmv-minikube-0.27.0/share/go/src/k8s.io/minikube/hack/jenkins/osx_integration_tests_virtualbox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/10qpy9h76viql1744dacngh85qa1qcmv-minikube-0.27.0/share/go/src/k8s.io/minikube/hack/godeps/godep-update-k8s.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/10qpy9h76viql1744dacngh85qa1qcmv-minikube-0.27.0/share/go/src/k8s.io/minikube/hack/godeps/godep-save.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/10qpy9h76viql1744dacngh85qa1qcmv-minikube-0.27.0/share/go/src/k8s.io/minikube/hack/godeps/godep-restore.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/10qpy9h76viql1744dacngh85qa1qcmv-minikube-0.27.0/share/go/src/k8s.io/minikube/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/10qpy9h76viql1744dacngh85qa1qcmv-minikube-0.27.0...
/nix/store/vgkbwvkafyrry66x8s2m3k71i4nx1smj-minikube-0.27.0-bin
```
