From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl: apply upstream fix for locking race, minor cleanup
Date: Tue, 18 Sep 2018 22:46:01 +0000
Message-ID: <46870.c422583317@nixpkgs.nixlore.dev>
In-Reply-To: <46870@nixpkgs.nixlore.dev>
References: <46870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46870#issuecomment-422583317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46870&attempt_id=48b1da45-9239-4d9c-aab4-9b49d4f680e6)

Attempted: musl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2vz1b5jz175pagnza9mjkdnqap6dfd1h-musl-1.1.20-dev
patching script interpreter paths in /nix/store/2vz1b5jz175pagnza9mjkdnqap6dfd1h-musl-1.1.20-dev
/nix/store/2vz1b5jz175pagnza9mjkdnqap6dfd1h-musl-1.1.20-dev/bin/musl-gcc: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2vz1b5jz175pagnza9mjkdnqap6dfd1h-musl-1.1.20-dev/bin/ld.musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2vz1b5jz175pagnza9mjkdnqap6dfd1h-musl-1.1.20-dev/bin/musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2vz1b5jz175pagnza9mjkdnqap6dfd1h-musl-1.1.20-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/mx355dgpdhhfx3ivwdaqlljadi2i1gva-musl-1.1.20-debug
patching script interpreter paths in /nix/store/mx355dgpdhhfx3ivwdaqlljadi2i1gva-musl-1.1.20-debug
checking for references to /build in /nix/store/mx355dgpdhhfx3ivwdaqlljadi2i1gva-musl-1.1.20-debug...
/nix/store/5cnzzdqbhnj26r748wq3vxas1y48a3nq-musl-1.1.20
```
