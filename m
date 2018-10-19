From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2nix: 1.2.1 -> 1.3.0
Date: Fri, 19 Oct 2018 15:03:45 +0000
Message-ID: <48710.c431394053@nixpkgs.nixlore.dev>
In-Reply-To: <48710@nixpkgs.nixlore.dev>
References: <48710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48710#issuecomment-431394053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48710&attempt_id=41237a3f-58f7-4b4d-a789-0437475b7d1c)

Attempted: go2nix

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/kjp1yvw54zlbmv5d04dnh2a38jkd6pyr-go2nix-1.3.0-bin/bin
patching script interpreter paths in /nix/store/kjp1yvw54zlbmv5d04dnh2a38jkd6pyr-go2nix-1.3.0-bin
checking for references to /build in /nix/store/kjp1yvw54zlbmv5d04dnh2a38jkd6pyr-go2nix-1.3.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/7xxlcjdxr9i9l1z6xawv1l7dxzdfprrb-go2nix-1.3.0-man
gzipping man pages under /nix/store/7xxlcjdxr9i9l1z6xawv1l7dxzdfprrb-go2nix-1.3.0-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7xxlcjdxr9i9l1z6xawv1l7dxzdfprrb-go2nix-1.3.0-man
checking for references to /build in /nix/store/7xxlcjdxr9i9l1z6xawv1l7dxzdfprrb-go2nix-1.3.0-man...
/nix/store/kjp1yvw54zlbmv5d04dnh2a38jkd6pyr-go2nix-1.3.0-bin
```
