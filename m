From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone-cli: add package
Date: Tue, 10 Jul 2018 15:05:27 +0000
Message-ID: <43244.c403856280@nixpkgs.nixlore.dev>
In-Reply-To: <43244@nixpkgs.nixlore.dev>
References: <43244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43244#issuecomment-403856280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43244&attempt_id=1297b5dc-1d68-4aa3-842c-3d6a7be23cf4)

Attempted: drone-cli

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/k9sirkg8mg6d80gl4d861k0fb6sa0fhd-drone-cli-0.8.6-bin/bin 
patching script interpreter paths in /nix/store/k9sirkg8mg6d80gl4d861k0fb6sa0fhd-drone-cli-0.8.6-bin
checking for references to /tmp/nix-build-drone-cli-0.8.6.drv-0 in /nix/store/k9sirkg8mg6d80gl4d861k0fb6sa0fhd-drone-cli-0.8.6-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/b14944k3rfhjnbpjnr81dgv6k53zpjsi-drone-cli-0.8.6
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b14944k3rfhjnbpjnr81dgv6k53zpjsi-drone-cli-0.8.6
/nix/store/b14944k3rfhjnbpjnr81dgv6k53zpjsi-drone-cli-0.8.6/share/go/src/github.com/drone/drone-cli/.drone.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/b14944k3rfhjnbpjnr81dgv6k53zpjsi-drone-cli-0.8.6/share/go/src/github.com/drone/drone-cli/vendor/github.com/docker/docker/hack/generate-authors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /tmp/nix-build-drone-cli-0.8.6.drv-0 in /nix/store/b14944k3rfhjnbpjnr81dgv6k53zpjsi-drone-cli-0.8.6...
/nix/store/k9sirkg8mg6d80gl4d861k0fb6sa0fhd-drone-cli-0.8.6-bin
```
