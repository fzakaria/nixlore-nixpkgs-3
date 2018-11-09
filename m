From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] up: init at 0.3.1
Date: Fri, 09 Nov 2018 13:39:39 +0000
Message-ID: <50018.c437362139@nixpkgs.nixlore.dev>
In-Reply-To: <50018@nixpkgs.nixlore.dev>
References: <50018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50018#issuecomment-437362139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50018&attempt_id=5996f18a-f1e2-4253-9c0d-872186bf3736)

Attempted: up

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6ms9g1cq5msn0654nd0r924mwrcr2z42-up-0.3.1-bin
shrinking /nix/store/6ms9g1cq5msn0654nd0r924mwrcr2z42-up-0.3.1-bin/bin/up
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ms9g1cq5msn0654nd0r924mwrcr2z42-up-0.3.1-bin/bin
patching script interpreter paths in /nix/store/6ms9g1cq5msn0654nd0r924mwrcr2z42-up-0.3.1-bin
checking for references to /build in /nix/store/6ms9g1cq5msn0654nd0r924mwrcr2z42-up-0.3.1-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/6ms9g1cq5msn0654nd0r924mwrcr2z42-up-0.3.1-bin
```
