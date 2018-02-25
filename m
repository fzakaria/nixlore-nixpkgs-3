From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 0.11 -> 0.12
Date: Sun, 25 Feb 2018 21:52:22 +0000
Message-ID: <35576.c368348311@nixpkgs.nixlore.dev>
In-Reply-To: <35576@nixpkgs.nixlore.dev>
References: <35576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35576#issuecomment-368348311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35576&attempt_id=7e7f23fa-8854-4580-b795-7f82aba20989)

Partial log (click to expand)
```
/nix/store/wjypvzsmkb9q5vfg69kwzpa0m407ql62-buildah-0.12/share/go/src/github.com/projectatomic/buildah/ostree_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/wjypvzsmkb9q5vfg69kwzpa0m407ql62-buildah-0.12/share/go/src/github.com/projectatomic/buildah/selinux_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/wjypvzsmkb9q5vfg69kwzpa0m407ql62-buildah-0.12/share/go/src/github.com/projectatomic/buildah/tests/test_buildah_build_rpm.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/wjypvzsmkb9q5vfg69kwzpa0m407ql62-buildah-0.12/share/go/src/github.com/projectatomic/buildah/tests/test_runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/wjypvzsmkb9q5vfg69kwzpa0m407ql62-buildah-0.12/share/go/src/github.com/projectatomic/buildah/tests/validate/git-validation.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/wjypvzsmkb9q5vfg69kwzpa0m407ql62-buildah-0.12/share/go/src/github.com/projectatomic/buildah/tests/validate/gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/wjypvzsmkb9q5vfg69kwzpa0m407ql62-buildah-0.12/share/go/src/github.com/projectatomic/buildah/tests/validate/gometalinter.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/wjypvzsmkb9q5vfg69kwzpa0m407ql62-buildah-0.12/share/go/src/github.com/projectatomic/buildah/tests/validate/govet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/wjypvzsmkb9q5vfg69kwzpa0m407ql62-buildah-0.12...
/nix/store/mn3y00mpm4acykf5gan4qdjxlvm0r4yn-buildah-0.12-bin
```
