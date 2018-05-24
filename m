From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 0.1.29 -> 0.1.30
Date: Thu, 24 May 2018 09:55:50 +0000
Message-ID: <41014.c391657900@nixpkgs.nixlore.dev>
In-Reply-To: <41014@nixpkgs.nixlore.dev>
References: <41014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41014#issuecomment-391657900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41014&attempt_id=7f559e16-b81a-4303-ad24-5b83035729e1)

Attempted: skopeo

Partial log (click to expand)
```
/nix/store/w6qrkjl4b7ylrm73l6qlwf8wrrg3k8gv-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/libdm_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/w6qrkjl4b7ylrm73l6qlwf8wrrg3k8gv-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/make.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/w6qrkjl4b7ylrm73l6qlwf8wrrg3k8gv-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/make/test-integration: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/w6qrkjl4b7ylrm73l6qlwf8wrrg3k8gv-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-git-marks: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/w6qrkjl4b7ylrm73l6qlwf8wrrg3k8gv-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-gofmt: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/w6qrkjl4b7ylrm73l6qlwf8wrrg3k8gv-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-lint: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/w6qrkjl4b7ylrm73l6qlwf8wrrg3k8gv-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-vet: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/w6qrkjl4b7ylrm73l6qlwf8wrrg3k8gv-skopeo-0.1.30/share/go/src/github.com/projectatomic/skopeo/hack/travis_osx.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/w6qrkjl4b7ylrm73l6qlwf8wrrg3k8gv-skopeo-0.1.30...
/nix/store/y09albhvia0bgg5xddhdsmfvm3x42xmy-skopeo-0.1.30-bin
```
