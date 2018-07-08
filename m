From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 0.12 -> 1.1
Date: Sun, 08 Jul 2018 07:59:21 +0000
Message-ID: <43197.c403270175@nixpkgs.nixlore.dev>
In-Reply-To: <43197@nixpkgs.nixlore.dev>
References: <43197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43197#issuecomment-403270175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43197&attempt_id=0e894557-ff2b-4aca-859c-6757cd3eeac4)

Attempted: buildah

Partial log (click to expand)
```
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/tests/validate/govet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/tests/validate/gometalinter.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/tests/validate/gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/tests/validate/git-validation.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/examples/copy.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -x"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/examples/all-the-things.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -x"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/examples/lighttpd.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -x"
/nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1/share/go/src/github.com/projectatomic/buildah/selinux_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /tmp/nix-build-buildah-1.1.drv-0 in /nix/store/wwxfj69wfkni7dijw4442pq2hmwx6w64-buildah-1.1...
/nix/store/abgp2dw4n3xzcd8mrga14xdwxy8pbdp2-buildah-1.1-bin
```
