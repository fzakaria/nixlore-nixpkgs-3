From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadvisor: 0.29.1 -> 0.30.2
Date: Thu, 09 Aug 2018 02:56:03 +0000
Message-ID: <44797.c411620438@nixpkgs.nixlore.dev>
In-Reply-To: <44797@nixpkgs.nixlore.dev>
References: <44797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44797#issuecomment-411620438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44797&attempt_id=60141a54-d062-41ac-8d09-5511517624fb)

Attempted: cadvisor

Partial log (click to expand)
```
github.com/google/cadvisor
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l0b4plknmlyc4iwxx4gd90122v17qfqv-cadvisor-0.30.2
shrinking /nix/store/l0b4plknmlyc4iwxx4gd90122v17qfqv-cadvisor-0.30.2/bin/cadvisor
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l0b4plknmlyc4iwxx4gd90122v17qfqv-cadvisor-0.30.2/bin
patching script interpreter paths in /nix/store/l0b4plknmlyc4iwxx4gd90122v17qfqv-cadvisor-0.30.2
checking for references to /build in /nix/store/l0b4plknmlyc4iwxx4gd90122v17qfqv-cadvisor-0.30.2...
/nix/store/l0b4plknmlyc4iwxx4gd90122v17qfqv-cadvisor-0.30.2
```
