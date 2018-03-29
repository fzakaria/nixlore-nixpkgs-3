From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 1.28 -> 1.29
Date: Thu, 29 Mar 2018 15:15:21 +0000
Message-ID: <38041.c377268961@nixpkgs.nixlore.dev>
In-Reply-To: <38041@nixpkgs.nixlore.dev>
References: <38041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38041#issuecomment-377268961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38041&attempt_id=e9cd30bf-662d-4f8a-9fc7-b15bb5f39d52)

Attempted: skopeo

Partial log (click to expand)
```
/nix/store/k7i7g7f8j0zlrghj1f81wv0rjcl6sgwj-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/libdm_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/k7i7g7f8j0zlrghj1f81wv0rjcl6sgwj-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/k7i7g7f8j0zlrghj1f81wv0rjcl6sgwj-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/test-integration: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/k7i7g7f8j0zlrghj1f81wv0rjcl6sgwj-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-git-marks: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/k7i7g7f8j0zlrghj1f81wv0rjcl6sgwj-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-gofmt: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/k7i7g7f8j0zlrghj1f81wv0rjcl6sgwj-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-lint: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/k7i7g7f8j0zlrghj1f81wv0rjcl6sgwj-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-vet: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/k7i7g7f8j0zlrghj1f81wv0rjcl6sgwj-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/travis_osx.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/k7i7g7f8j0zlrghj1f81wv0rjcl6sgwj-skopeo-0.1.29...
/nix/store/fm2nrmqxhkm12mh5yl7rj9zgmfar8b33-skopeo-0.1.29-bin
```
