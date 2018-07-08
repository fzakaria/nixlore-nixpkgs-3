From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 0.12 -> 1.1
Date: Sun, 08 Jul 2018 08:11:48 +0000
Message-ID: <43197.c403270883@nixpkgs.nixlore.dev>
In-Reply-To: <43197@nixpkgs.nixlore.dev>
References: <43197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43197#issuecomment-403270883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43197&attempt_id=e6b76615-c199-4bc7-b4f4-f05e9a1fbd18)

Attempted: buildah

Partial log (click to expand)
```
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/examples/lighttpd.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -x"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/.papr.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/tests/test_buildah_build_rpm.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/tests/test_runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/tests/validate/govet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/tests/validate/git-validation.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/tests/validate/gometalinter.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/tests/validate/gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1...
/nix/store/abgp2dw4n3xzcd8mrga14xdwxy8pbdp2-buildah-1.1-bin
```
