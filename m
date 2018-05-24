From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 0.1.29 -> 0.1.30
Date: Thu, 24 May 2018 09:04:52 +0000
Message-ID: <41014.c391643375@nixpkgs.nixlore.dev>
In-Reply-To: <41014@nixpkgs.nixlore.dev>
References: <41014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41014#issuecomment-391643375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41014&attempt_id=d0b99d41-a3b9-4e20-aa50-3cf7790e066e)

Attempted: skopeo

Partial log (click to expand)
```
/nix/store/00pdw4xa1i1wzz5j1arkw20qzf9gpb5j-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/btrfs_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/00pdw4xa1i1wzz5j1arkw20qzf9gpb5j-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/libdm_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/00pdw4xa1i1wzz5j1arkw20qzf9gpb5j-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-gofmt: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/00pdw4xa1i1wzz5j1arkw20qzf9gpb5j-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/make/test-integration: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/00pdw4xa1i1wzz5j1arkw20qzf9gpb5j-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-vet: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/00pdw4xa1i1wzz5j1arkw20qzf9gpb5j-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-lint: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/00pdw4xa1i1wzz5j1arkw20qzf9gpb5j-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-git-marks: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/00pdw4xa1i1wzz5j1arkw20qzf9gpb5j-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/make.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/00pdw4xa1i1wzz5j1arkw20qzf9gpb5j-skopeo-0.1.30...
/nix/store/wdjqj16p90spal13av87rp42anzzpz29-skopeo-0.1.30-bin
```
