From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skopeo: remove the patch by setting a variable at build time
Date: Thu, 08 Feb 2018 16:20:18 +0000
Message-ID: <34446.c364164364@nixpkgs.nixlore.dev>
In-Reply-To: <34446@nixpkgs.nixlore.dev>
References: <34446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34446#issuecomment-364164364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34446&attempt_id=b7eb2af6-f6a2-4c15-bc17-3807d37a521a)

Partial log (click to expand)
```
/nix/store/9vwbc21lfnrvl0bmy9fazwz5ssyy3i5x-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/libdm_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/9vwbc21lfnrvl0bmy9fazwz5ssyy3i5x-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/make.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/9vwbc21lfnrvl0bmy9fazwz5ssyy3i5x-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/make/test-integration: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/9vwbc21lfnrvl0bmy9fazwz5ssyy3i5x-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-git-marks: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/9vwbc21lfnrvl0bmy9fazwz5ssyy3i5x-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-gofmt: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/9vwbc21lfnrvl0bmy9fazwz5ssyy3i5x-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-lint: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/9vwbc21lfnrvl0bmy9fazwz5ssyy3i5x-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-vet: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/9vwbc21lfnrvl0bmy9fazwz5ssyy3i5x-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/travis_osx.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/9vwbc21lfnrvl0bmy9fazwz5ssyy3i5x-skopeo-0.1.28...
/nix/store/p13y13gxip3hg3xg516lrg8i1wqappf0-skopeo-0.1.28-bin
```
