From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: Add the kvm2 driver
Date: Fri, 27 Apr 2018 08:01:19 +0000
Message-ID: <39438.c384896236@nixpkgs.nixlore.dev>
In-Reply-To: <39438@nixpkgs.nixlore.dev>
References: <39438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39438#issuecomment-384896236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39438&attempt_id=f7fca108-774f-4ebe-bee1-c669f1a8df47)

Attempted: minikube

Partial log (click to expand)
```
/nix/store/kx938ch925sh2c81x6rwnjnw2g3805ca-minikube-0.26.0/share/go/src/k8s.io/minikube/hack/jenkins/common.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/kx938ch925sh2c81x6rwnjnw2g3805ca-minikube-0.26.0/share/go/src/k8s.io/minikube/hack/jenkins/release_github_page.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/kx938ch925sh2c81x6rwnjnw2g3805ca-minikube-0.26.0/share/go/src/k8s.io/minikube/hack/jenkins/release_update_installers.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/kx938ch925sh2c81x6rwnjnw2g3805ca-minikube-0.26.0/share/go/src/k8s.io/minikube/hack/jenkins/release_build_and_upload.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/kx938ch925sh2c81x6rwnjnw2g3805ca-minikube-0.26.0/share/go/src/k8s.io/minikube/hack/jenkins/osx_integration_tests_hyperkit.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/kx938ch925sh2c81x6rwnjnw2g3805ca-minikube-0.26.0/share/go/src/k8s.io/minikube/hack/godeps/godep-save.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/kx938ch925sh2c81x6rwnjnw2g3805ca-minikube-0.26.0/share/go/src/k8s.io/minikube/hack/godeps/godep-update-k8s.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/kx938ch925sh2c81x6rwnjnw2g3805ca-minikube-0.26.0/share/go/src/k8s.io/minikube/hack/godeps/godep-restore.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/kx938ch925sh2c81x6rwnjnw2g3805ca-minikube-0.26.0...
/nix/store/k2zs1s8sr6sc4c0fh5dik5pgsvpq3kfh-minikube-0.26.0-bin
```
