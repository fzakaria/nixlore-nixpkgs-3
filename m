From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add openconnect pa
Date: Sat, 17 Nov 2018 20:14:28 +0000
Message-ID: <50513.c439644571@nixpkgs.nixlore.dev>
In-Reply-To: <50513@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513#issuecomment-439644571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50513&attempt_id=bdf2fb6c-c7a4-4520-831e-7716c9f15cd3)

Attempted: openconnect_pa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/4cqgljvjsi2msd832kkg9l9q04d1p3g9-openconnect_pa-unstable-2018-10-08/lib  /nix/store/4cqgljvjsi2msd832kkg9l9q04d1p3g9-openconnect_pa-unstable-2018-10-08/sbin
patching script interpreter paths in /nix/store/4cqgljvjsi2msd832kkg9l9q04d1p3g9-openconnect_pa-unstable-2018-10-08
checking for references to /build in /nix/store/4cqgljvjsi2msd832kkg9l9q04d1p3g9-openconnect_pa-unstable-2018-10-08...
moving /nix/store/4cqgljvjsi2msd832kkg9l9q04d1p3g9-openconnect_pa-unstable-2018-10-08/sbin/* to /nix/store/4cqgljvjsi2msd832kkg9l9q04d1p3g9-openconnect_pa-unstable-2018-10-08/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/wf6n1nfqh5n5jsk70afr1dcp9z4ksrp3-openconnect_pa-unstable-2018-10-08-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wf6n1nfqh5n5jsk70afr1dcp9z4ksrp3-openconnect_pa-unstable-2018-10-08-dev/lib
patching script interpreter paths in /nix/store/wf6n1nfqh5n5jsk70afr1dcp9z4ksrp3-openconnect_pa-unstable-2018-10-08-dev
checking for references to /build in /nix/store/wf6n1nfqh5n5jsk70afr1dcp9z4ksrp3-openconnect_pa-unstable-2018-10-08-dev...
/nix/store/4cqgljvjsi2msd832kkg9l9q04d1p3g9-openconnect_pa-unstable-2018-10-08
```
