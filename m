From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmfocus: init at 1.0.2
Date: Tue, 02 Oct 2018 15:36:38 +0000
Message-ID: <47662.c426321169@nixpkgs.nixlore.dev>
In-Reply-To: <47662@nixpkgs.nixlore.dev>
References: <47662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47662#issuecomment-426321169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47662&attempt_id=8f562c69-3d89-48cf-b9da-69c1c23b2f54)

Attempted: wmfocus

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bxxr0f2c6ii6j4ghc1y5s8a36fzwkamx-wmfocus-1.0.2
shrinking /nix/store/bxxr0f2c6ii6j4ghc1y5s8a36fzwkamx-wmfocus-1.0.2/bin/wmfocus
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxxr0f2c6ii6j4ghc1y5s8a36fzwkamx-wmfocus-1.0.2/bin
patching script interpreter paths in /nix/store/bxxr0f2c6ii6j4ghc1y5s8a36fzwkamx-wmfocus-1.0.2
checking for references to /build in /nix/store/bxxr0f2c6ii6j4ghc1y5s8a36fzwkamx-wmfocus-1.0.2...
/nix/store/bxxr0f2c6ii6j4ghc1y5s8a36fzwkamx-wmfocus-1.0.2
```
