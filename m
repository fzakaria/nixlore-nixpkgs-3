From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errbot: 5.1.3 -> 5.2.0
Date: Sat, 26 May 2018 23:33:51 +0000
Message-ID: <41119.c392294593@nixpkgs.nixlore.dev>
In-Reply-To: <41119@nixpkgs.nixlore.dev>
References: <41119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41119#issuecomment-392294593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41119&attempt_id=40afa1e5-862e-4cdd-a2ae-0f606f2b3447)

Attempted: errbot

Partial log (click to expand)
```
Successfully installed errbot-5.2.0
/build/errbot-5.2.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gfvsdshvr4135r231wzcl2n5if66r0ws-errbot-5.2.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gfvsdshvr4135r231wzcl2n5if66r0ws-errbot-5.2.0/lib  /nix/store/gfvsdshvr4135r231wzcl2n5if66r0ws-errbot-5.2.0/bin
patching script interpreter paths in /nix/store/gfvsdshvr4135r231wzcl2n5if66r0ws-errbot-5.2.0
checking for references to /build in /nix/store/gfvsdshvr4135r231wzcl2n5if66r0ws-errbot-5.2.0...
wrapping `/nix/store/gfvsdshvr4135r231wzcl2n5if66r0ws-errbot-5.2.0/bin/errbot'...
/nix/store/gfvsdshvr4135r231wzcl2n5if66r0ws-errbot-5.2.0
```
