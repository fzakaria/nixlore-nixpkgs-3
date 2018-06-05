From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-machine-kvm2: init at 0.27.0
Date: Tue, 05 Jun 2018 21:35:42 +0000
Message-ID: <41498.c394868304@nixpkgs.nixlore.dev>
In-Reply-To: <41498@nixpkgs.nixlore.dev>
References: <41498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41498#issuecomment-394868304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41498&attempt_id=bfb31ac7-ab98-4f72-ae93-6d1dab4e933d)

Attempted: docker-machine-kvm2

Partial log (click to expand)
```
/nix/store/0cxl0fv99chycvw9nhmk2q7wg6rpnk3v-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/hack/jenkins/minikube_cross_build_and_upload.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/0cxl0fv99chycvw9nhmk2q7wg6rpnk3v-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/hack/jenkins/minishift_linux_integration_tests_kvm.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/0cxl0fv99chycvw9nhmk2q7wg6rpnk3v-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/hack/jenkins/release_github_page.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/0cxl0fv99chycvw9nhmk2q7wg6rpnk3v-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/hack/jenkins/minikube_set_pending.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/0cxl0fv99chycvw9nhmk2q7wg6rpnk3v-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/hack/cover.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/0cxl0fv99chycvw9nhmk2q7wg6rpnk3v-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/hack/godeps/godep-update-k8s.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/0cxl0fv99chycvw9nhmk2q7wg6rpnk3v-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/hack/godeps/godep-save.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/0cxl0fv99chycvw9nhmk2q7wg6rpnk3v-docker-machine-kvm2-0.27.0/share/go/src/k8s.io/minikube/hack/godeps/godep-restore.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/0cxl0fv99chycvw9nhmk2q7wg6rpnk3v-docker-machine-kvm2-0.27.0...
/nix/store/34c3k01kb4zrpa7chwgj9ffnbs88qas3-docker-machine-kvm2-0.27.0-bin
```
