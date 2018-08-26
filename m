From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 16:37:45 +0000
Message-ID: <45630.c416051606@nixpkgs.nixlore.dev>
In-Reply-To: <45630@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#issuecomment-416051606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45630&attempt_id=4e99e5ea-ddfa-4022-a2cf-a0e43dcd1359)

Attempted: docker, kubernetes

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/2i4hik7ipaswmj20w8k7zak1dr27hf0x-kubernetes-1.10.5-man
checking for references to /build in /nix/store/2i4hik7ipaswmj20w8k7zak1dr27hf0x-kubernetes-1.10.5-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/vy3s0zrk8cqvqvh343snzij0p51dmnq1-kubernetes-1.10.5-pause
shrinking /nix/store/vy3s0zrk8cqvqvh343snzij0p51dmnq1-kubernetes-1.10.5-pause/bin/pause
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vy3s0zrk8cqvqvh343snzij0p51dmnq1-kubernetes-1.10.5-pause/bin
patching script interpreter paths in /nix/store/vy3s0zrk8cqvqvh343snzij0p51dmnq1-kubernetes-1.10.5-pause
checking for references to /build in /nix/store/vy3s0zrk8cqvqvh343snzij0p51dmnq1-kubernetes-1.10.5-pause...
/nix/store/mipfcs3kfnj9vw8zwwb46qsc7nlklb41-docker-18.06.1-ce
/nix/store/2hc0gxwlp0qsf6qjar95l8v7f5jd7s7k-kubernetes-1.10.5
```
