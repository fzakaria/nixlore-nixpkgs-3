From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 6.0.2 -> 6.2.0
Date: Mon, 19 Nov 2018 13:55:50 +0000
Message-ID: <50724.c439900508@nixpkgs.nixlore.dev>
In-Reply-To: <50724@nixpkgs.nixlore.dev>
References: <50724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50724#issuecomment-439900508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50724&attempt_id=f89f2edd-0dc0-4055-ba29-5154582d3a3b)

Attempted: insomnia

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/48j1d5827n6703ylkkpla596alpcd2ab-insomnia-6.2.0
shrinking /nix/store/48j1d5827n6703ylkkpla596alpcd2ab-insomnia-6.2.0/lib/libffmpeg.so
shrinking /nix/store/48j1d5827n6703ylkkpla596alpcd2ab-insomnia-6.2.0/lib/libnode.so
shrinking /nix/store/48j1d5827n6703ylkkpla596alpcd2ab-insomnia-6.2.0/share/insomnia/insomnia
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/48j1d5827n6703ylkkpla596alpcd2ab-insomnia-6.2.0/lib  /nix/store/48j1d5827n6703ylkkpla596alpcd2ab-insomnia-6.2.0/bin
patching script interpreter paths in /nix/store/48j1d5827n6703ylkkpla596alpcd2ab-insomnia-6.2.0
checking for references to /build in /nix/store/48j1d5827n6703ylkkpla596alpcd2ab-insomnia-6.2.0...
/nix/store/48j1d5827n6703ylkkpla596alpcd2ab-insomnia-6.2.0
```
