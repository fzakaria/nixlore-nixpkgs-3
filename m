From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: respect cross compilation for 18.09
Date: Wed, 05 Sep 2018 21:01:55 +0000
Message-ID: <46108.c418880279@nixpkgs.nixlore.dev>
In-Reply-To: <46108@nixpkgs.nixlore.dev>
References: <46108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46108#issuecomment-418880279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46108&attempt_id=8ac0d418-5e6c-43dd-be1c-6132b2cd5a64)

Attempted: dhcpcd, stdenv

Partial log (click to expand)
```
shrinking /nix/store/a0pk7218d5skq55yg8a4sp820l22z9zx-dhcpcd-7.0.8/sbin/dhcpcd
gzipping man pages under /nix/store/a0pk7218d5skq55yg8a4sp820l22z9zx-dhcpcd-7.0.8/share/man/
strip is /nix/store/830hkkm6q88wx7zfrilbkl9xmv5n8yrg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0pk7218d5skq55yg8a4sp820l22z9zx-dhcpcd-7.0.8/lib  /nix/store/a0pk7218d5skq55yg8a4sp820l22z9zx-dhcpcd-7.0.8/libexec  /nix/store/a0pk7218d5skq55yg8a4sp820l22z9zx-dhcpcd-7.0.8/sbin
patching script interpreter paths in /nix/store/a0pk7218d5skq55yg8a4sp820l22z9zx-dhcpcd-7.0.8
/nix/store/a0pk7218d5skq55yg8a4sp820l22z9zx-dhcpcd-7.0.8/libexec/dhcpcd-run-hooks: interpreter directive changed from "/bin/sh" to "/nix/store/1sdylxi5pq4ja5dr5g4m83bv1m3hc92f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/a0pk7218d5skq55yg8a4sp820l22z9zx-dhcpcd-7.0.8...
moving /nix/store/a0pk7218d5skq55yg8a4sp820l22z9zx-dhcpcd-7.0.8/sbin/* to /nix/store/a0pk7218d5skq55yg8a4sp820l22z9zx-dhcpcd-7.0.8/bin
/nix/store/a0pk7218d5skq55yg8a4sp820l22z9zx-dhcpcd-7.0.8
/nix/store/syn3p6a0xk1livqsqv41avdddh7660ww-stdenv-linux
```
