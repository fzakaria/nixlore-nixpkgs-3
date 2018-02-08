From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skopeo: remove the patch by setting a variable at build time
Date: Thu, 08 Feb 2018 16:19:23 +0000
Message-ID: <34446.c364164018@nixpkgs.nixlore.dev>
In-Reply-To: <34446@nixpkgs.nixlore.dev>
References: <34446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34446#issuecomment-364164018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34446&attempt_id=b0a2c6a8-b838-466e-aeb0-90148326b0a2)

Partial log (click to expand)
```
/nix/store/g4m60hplr14d45ilij8v21hlaay4b3y5-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/travis_osx.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/g4m60hplr14d45ilij8v21hlaay4b3y5-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/btrfs_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/g4m60hplr14d45ilij8v21hlaay4b3y5-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/make/test-integration: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/g4m60hplr14d45ilij8v21hlaay4b3y5-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-lint: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/g4m60hplr14d45ilij8v21hlaay4b3y5-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-git-marks: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/g4m60hplr14d45ilij8v21hlaay4b3y5-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-vet: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/g4m60hplr14d45ilij8v21hlaay4b3y5-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-gofmt: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/g4m60hplr14d45ilij8v21hlaay4b3y5-skopeo-0.1.28/share/go/src/github.com/projectatomic/skopeo/hack/libdm_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-skopeo-0.1.28.drv-0 in /nix/store/g4m60hplr14d45ilij8v21hlaay4b3y5-skopeo-0.1.28...
/nix/store/wydkjhgfz68fgykyxlxmk63fgmj0jlgb-skopeo-0.1.28-bin
```
