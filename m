From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.71.0 -> 0.72.0
Date: Fri, 11 May 2018 15:08:30 +0000
Message-ID: <40358.c388392362@nixpkgs.nixlore.dev>
In-Reply-To: <40358@nixpkgs.nixlore.dev>
References: <40358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40358#issuecomment-388392362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40358&attempt_id=4597c82d-a88e-4d5b-b1e8-0884b8481442)

Attempted: flow

Partial log (click to expand)
```
cp _build/src/flow.native bin/flow
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sxq54vh13q17bn31lsz9gszx4abr8qcc-flow-0.72.0
shrinking /nix/store/sxq54vh13q17bn31lsz9gszx4abr8qcc-flow-0.72.0/bin/flow
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sxq54vh13q17bn31lsz9gszx4abr8qcc-flow-0.72.0/bin
patching script interpreter paths in /nix/store/sxq54vh13q17bn31lsz9gszx4abr8qcc-flow-0.72.0
checking for references to /build in /nix/store/sxq54vh13q17bn31lsz9gszx4abr8qcc-flow-0.72.0...
/nix/store/sxq54vh13q17bn31lsz9gszx4abr8qcc-flow-0.72.0
```
