From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firehol: 3.1.5 -> 3.1.6
Date: Fri, 24 Aug 2018 18:04:04 +0000
Message-ID: <45598.c415837058@nixpkgs.nixlore.dev>
In-Reply-To: <45598@nixpkgs.nixlore.dev>
References: <45598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45598#issuecomment-415837058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45598&attempt_id=e78fef58-5410-4ef5-9bf2-a568e4ffa60b)

Attempted: firehol

Partial log (click to expand)
```
/nix/store/vfmbda3d1aa0s0frpvgxfkkzpg5s256s-firehol-3.1.6/share/doc/firehol/examples/adblock.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/vfmbda3d1aa0s0frpvgxfkkzpg5s256s-firehol-3.1.6/share/doc/firehol/contrib/ipset-apply.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vfmbda3d1aa0s0frpvgxfkkzpg5s256s-firehol-3.1.6/share/doc/firehol/contrib/dnsbl-ipset.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vfmbda3d1aa0s0frpvgxfkkzpg5s256s-firehol-3.1.6/libexec/firehol/3.1.6/vnetbuild: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vfmbda3d1aa0s0frpvgxfkkzpg5s256s-firehol-3.1.6/libexec/firehol/3.1.6/update-ipsets: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vfmbda3d1aa0s0frpvgxfkkzpg5s256s-firehol-3.1.6/libexec/firehol/3.1.6/link-balancer: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vfmbda3d1aa0s0frpvgxfkkzpg5s256s-firehol-3.1.6/libexec/firehol/3.1.6/fireqos: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vfmbda3d1aa0s0frpvgxfkkzpg5s256s-firehol-3.1.6/libexec/firehol/3.1.6/firehol: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/vfmbda3d1aa0s0frpvgxfkkzpg5s256s-firehol-3.1.6...
moving /nix/store/vfmbda3d1aa0s0frpvgxfkkzpg5s256s-firehol-3.1.6/sbin/* to /nix/store/vfmbda3d1aa0s0frpvgxfkkzpg5s256s-firehol-3.1.6/bin
```
