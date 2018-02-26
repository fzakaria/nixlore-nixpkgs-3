From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.3 -> 0.5.4
Date: Mon, 26 Feb 2018 20:34:03 +0000
Message-ID: <35678.c368640676@nixpkgs.nixlore.dev>
In-Reply-To: <35678@nixpkgs.nixlore.dev>
References: <35678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35678#issuecomment-368640676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35678&attempt_id=f2486663-0e44-42a4-a8c1-24e34692cfc3)

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/cc5wiigy3yxlv9j1i9wyz88fd9xgn08b-sequeler-0.5.4/bin/com.github.alecaddd.sequeler
shrinking RPATHs of ELF executables and libraries in /nix/store/cc5wiigy3yxlv9j1i9wyz88fd9xgn08b-sequeler-0.5.4
shrinking /nix/store/cc5wiigy3yxlv9j1i9wyz88fd9xgn08b-sequeler-0.5.4/bin/.com.github.alecaddd.sequeler-wrapped
strip is /nix/store/97ahf6sg6mwnl98bksrjvbp4zb4yq44n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cc5wiigy3yxlv9j1i9wyz88fd9xgn08b-sequeler-0.5.4/bin 
patching script interpreter paths in /nix/store/cc5wiigy3yxlv9j1i9wyz88fd9xgn08b-sequeler-0.5.4
checking for references to /tmp/nix-build-sequeler-0.5.4.drv-0 in /nix/store/cc5wiigy3yxlv9j1i9wyz88fd9xgn08b-sequeler-0.5.4...
```
