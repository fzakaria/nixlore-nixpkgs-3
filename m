From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 18.08.1.1 -> 18.08.3.1
Date: Thu, 25 Oct 2018 21:30:01 +0000
Message-ID: <49121.c433212532@nixpkgs.nixlore.dev>
In-Reply-To: <49121@nixpkgs.nixlore.dev>
References: <49121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49121#issuecomment-433212532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49121&attempt_id=dbe4d736-7e6f-4f9c-b4d9-6bfe350aa061)

Attempted: slurm

Partial log (click to expand)
```
gzipping man pages under /nix/store/5bpiax51vkz2kdalj526nddm1zw9k02n-slurm-18.08.3.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5bpiax51vkz2kdalj526nddm1zw9k02n-slurm-18.08.3.1/lib  /nix/store/5bpiax51vkz2kdalj526nddm1zw9k02n-slurm-18.08.3.1/bin  /nix/store/5bpiax51vkz2kdalj526nddm1zw9k02n-slurm-18.08.3.1/sbin
patching script interpreter paths in /nix/store/5bpiax51vkz2kdalj526nddm1zw9k02n-slurm-18.08.3.1
checking for references to /build in /nix/store/5bpiax51vkz2kdalj526nddm1zw9k02n-slurm-18.08.3.1...
moving /nix/store/5bpiax51vkz2kdalj526nddm1zw9k02n-slurm-18.08.3.1/sbin/* to /nix/store/5bpiax51vkz2kdalj526nddm1zw9k02n-slurm-18.08.3.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/awgqzm0f0bf9xh5mdicb8wvf1vwmj2fs-slurm-18.08.3.1-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/awgqzm0f0bf9xh5mdicb8wvf1vwmj2fs-slurm-18.08.3.1-dev
checking for references to /build in /nix/store/awgqzm0f0bf9xh5mdicb8wvf1vwmj2fs-slurm-18.08.3.1-dev...
```
