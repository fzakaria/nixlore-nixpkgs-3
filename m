From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: 1.8.1 -> 1.9.0
Date: Tue, 15 May 2018 13:35:17 +0000
Message-ID: <40513.c389168620@nixpkgs.nixlore.dev>
In-Reply-To: <40513@nixpkgs.nixlore.dev>
References: <40513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40513#issuecomment-389168620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40513&attempt_id=9b27e405-7a48-4403-8964-6ce932cdb169)

Attempted: kops

Partial log (click to expand)
```
/nix/store/wvzwbj48wr9aygmm1slagk3ylnlmd1zb-kops-1.9.0/share/go/src/k8s.io/kops/vendor/github.com/weaveworks/mesh/lint: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/wvzwbj48wr9aygmm1slagk3ylnlmd1zb-kops-1.9.0/share/go/src/k8s.io/kops/vendor/k8s.io/apiserver/pkg/util/webhook/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/wvzwbj48wr9aygmm1slagk3ylnlmd1zb-kops-1.9.0/share/go/src/k8s.io/kops/vendor/k8s.io/apiserver/plugin/pkg/authorizer/webhook/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/wvzwbj48wr9aygmm1slagk3ylnlmd1zb-kops-1.9.0/share/go/src/k8s.io/kops/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/wvzwbj48wr9aygmm1slagk3ylnlmd1zb-kops-1.9.0/share/go/src/k8s.io/kops/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/wvzwbj48wr9aygmm1slagk3ylnlmd1zb-kops-1.9.0/share/go/src/k8s.io/kops/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/wvzwbj48wr9aygmm1slagk3ylnlmd1zb-kops-1.9.0/share/go/src/k8s.io/kops/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/wvzwbj48wr9aygmm1slagk3ylnlmd1zb-kops-1.9.0/share/go/src/k8s.io/kops/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/wvzwbj48wr9aygmm1slagk3ylnlmd1zb-kops-1.9.0...
/nix/store/bapdi4b5cwrjd51bfnyr1mgg896l0rqz-kops-1.9.0-bin
```
