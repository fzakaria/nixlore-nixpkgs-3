From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.7.1 -> 4.8.1
Date: Tue, 16 Oct 2018 17:59:22 +0000
Message-ID: <48579.c430336642@nixpkgs.nixlore.dev>
In-Reply-To: <48579@nixpkgs.nixlore.dev>
References: <48579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48579#issuecomment-430336642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48579&attempt_id=8fa79b53-e54a-4da1-bb70-71ff05c5cfe9)

Attempted: z3

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k0g1xr1di0q2xmss7721by8xncdydqbs-z3-4.8.1-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k0g1xr1di0q2xmss7721by8xncdydqbs-z3-4.8.1-dev
checking for references to /build in /nix/store/k0g1xr1di0q2xmss7721by8xncdydqbs-z3-4.8.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6n13icp2ak67kklhvcialjgcd2j7r7qk-z3-4.8.1-python
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6n13icp2ak67kklhvcialjgcd2j7r7qk-z3-4.8.1-python/lib
patching script interpreter paths in /nix/store/6n13icp2ak67kklhvcialjgcd2j7r7qk-z3-4.8.1-python
checking for references to /build in /nix/store/6n13icp2ak67kklhvcialjgcd2j7r7qk-z3-4.8.1-python...
/nix/store/7ydd89rpb6zyy42jqa6s8c0szfgr0nav-z3-4.8.1
```
