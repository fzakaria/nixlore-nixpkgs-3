From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.cryptonite: fix for aarch64 and re-enable tests
Date: Mon, 15 Oct 2018 21:39:08 +0000
Message-ID: <48485.c430023755@nixpkgs.nixlore.dev>
In-Reply-To: <48485@nixpkgs.nixlore.dev>
References: <48485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48485#issuecomment-430023755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48485&attempt_id=b01c9914-e6dc-4aa2-a442-828eb9378092)

Attempted: haskellPackages.cryptonite

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vdy9gzbgi58czhgglx9si131wp6ly6n1-cryptonite-0.25/lib
patching script interpreter paths in /nix/store/vdy9gzbgi58czhgglx9si131wp6ly6n1-cryptonite-0.25
checking for references to /build in /nix/store/vdy9gzbgi58czhgglx9si131wp6ly6n1-cryptonite-0.25...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/kpchfabp4m6bcqqcxyfd9kkv443x40ls-cryptonite-0.25-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kpchfabp4m6bcqqcxyfd9kkv443x40ls-cryptonite-0.25-doc
checking for references to /build in /nix/store/kpchfabp4m6bcqqcxyfd9kkv443x40ls-cryptonite-0.25-doc...
/nix/store/vdy9gzbgi58czhgglx9si131wp6ly6n1-cryptonite-0.25
```
