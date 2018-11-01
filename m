From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minishift: 1.25.0 -> 1.26.1
Date: Thu, 01 Nov 2018 23:29:24 +0000
Message-ID: <49610.c435220950@nixpkgs.nixlore.dev>
In-Reply-To: <49610@nixpkgs.nixlore.dev>
References: <49610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49610#issuecomment-435220950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49610&attempt_id=3b70e5d1-3b89-4795-a9a1-f11ba01850ed)

Attempted: minishift

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c4r46h0x32zjfbgym0jbybd8x0l6g2l2-minishift-1.26.1-bin
shrinking /nix/store/c4r46h0x32zjfbgym0jbybd8x0l6g2l2-minishift-1.26.1-bin/bin/.minishift-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c4r46h0x32zjfbgym0jbybd8x0l6g2l2-minishift-1.26.1-bin/bin
patching script interpreter paths in /nix/store/c4r46h0x32zjfbgym0jbybd8x0l6g2l2-minishift-1.26.1-bin
checking for references to /build in /nix/store/c4r46h0x32zjfbgym0jbybd8x0l6g2l2-minishift-1.26.1-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
```
