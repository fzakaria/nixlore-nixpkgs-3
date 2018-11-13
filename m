From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] welle-io: 1.0-rc2 -> 1.0
Date: Tue, 13 Nov 2018 22:48:45 +0000
Message-ID: <50332.c438468259@nixpkgs.nixlore.dev>
In-Reply-To: <50332@nixpkgs.nixlore.dev>
References: <50332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50332#issuecomment-438468259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50332&attempt_id=d630c303-07dd-419c-affb-26bb59b558db)

Attempted: welle-io

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/07g5p032gc60cy8y7y1b0ajs9icg0ahl-welle-io-1.0
shrinking /nix/store/07g5p032gc60cy8y7y1b0ajs9icg0ahl-welle-io-1.0/bin/welle-io
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/07g5p032gc60cy8y7y1b0ajs9icg0ahl-welle-io-1.0/bin
patching script interpreter paths in /nix/store/07g5p032gc60cy8y7y1b0ajs9icg0ahl-welle-io-1.0
checking for references to /build in /nix/store/07g5p032gc60cy8y7y1b0ajs9icg0ahl-welle-io-1.0...
postPatchMkspecs
/nix/store/07g5p032gc60cy8y7y1b0ajs9icg0ahl-welle-io-1.0
```
