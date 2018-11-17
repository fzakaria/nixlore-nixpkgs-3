From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktop-file-utils: use patch for font media type
Date: Sat, 17 Nov 2018 13:26:17 +0000
Message-ID: <50493.c439616869@nixpkgs.nixlore.dev>
In-Reply-To: <50493@nixpkgs.nixlore.dev>
References: <50493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50493#issuecomment-439616869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50493&attempt_id=50cb46a6-5bea-4011-af86-352a88414969)

Attempted: zathura

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/74v3vinbhpgmpsxgpr6fj8xclhi81014-zathura-ps-0.2.6
shrinking /nix/store/74v3vinbhpgmpsxgpr6fj8xclhi81014-zathura-ps-0.2.6/lib/zathura/libps.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/74v3vinbhpgmpsxgpr6fj8xclhi81014-zathura-ps-0.2.6/lib
patching script interpreter paths in /nix/store/74v3vinbhpgmpsxgpr6fj8xclhi81014-zathura-ps-0.2.6
checking for references to /build in /nix/store/74v3vinbhpgmpsxgpr6fj8xclhi81014-zathura-ps-0.2.6...
building '/nix/store/aq8x35x684xjjxifyshgccwcqrbii02z-zathura-with-plugins-0.4.1.drv'...
/nix/store/zm86a982zp9rn81sf35x0m1kyw5nyxn9-zathura-with-plugins-0.4.1
```
