From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdbg: init at 3.0.0
Date: Sun, 14 Oct 2018 09:31:42 +0000
Message-ID: <48071.c429609987@nixpkgs.nixlore.dev>
In-Reply-To: <48071@nixpkgs.nixlore.dev>
References: <48071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48071#issuecomment-429609987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48071&attempt_id=2f8d43ec-80af-4fcb-8a17-7f92530bd489)

Attempted: kdbg

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x37md864fqg2ynf4j922rigik9b761pa-kdbg-3.0.0
shrinking /nix/store/x37md864fqg2ynf4j922rigik9b761pa-kdbg-3.0.0/bin/kdbg
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x37md864fqg2ynf4j922rigik9b761pa-kdbg-3.0.0/bin
patching script interpreter paths in /nix/store/x37md864fqg2ynf4j922rigik9b761pa-kdbg-3.0.0
checking for references to /build in /nix/store/x37md864fqg2ynf4j922rigik9b761pa-kdbg-3.0.0...
postPatchMkspecs
postPatchMkspecs
```
