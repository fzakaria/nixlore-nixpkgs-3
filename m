From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-viewer: 6.0 -> 7.0
Date: Wed, 08 Aug 2018 05:28:13 +0000
Message-ID: <44666.c411289601@nixpkgs.nixlore.dev>
In-Reply-To: <44666@nixpkgs.nixlore.dev>
References: <44666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44666#issuecomment-411289601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44666&attempt_id=c7828608-c376-4ae1-99e2-74452e780c0e)

Attempted: virt-viewer

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/48xl1ixhz9gjhi6p0d2ipl9q1927g4qz-virt-viewer-7.0
shrinking /nix/store/48xl1ixhz9gjhi6p0d2ipl9q1927g4qz-virt-viewer-7.0/bin/.virt-viewer-wrapped
shrinking /nix/store/48xl1ixhz9gjhi6p0d2ipl9q1927g4qz-virt-viewer-7.0/bin/.remote-viewer-wrapped
gzipping man pages under /nix/store/48xl1ixhz9gjhi6p0d2ipl9q1927g4qz-virt-viewer-7.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/48xl1ixhz9gjhi6p0d2ipl9q1927g4qz-virt-viewer-7.0/bin
patching script interpreter paths in /nix/store/48xl1ixhz9gjhi6p0d2ipl9q1927g4qz-virt-viewer-7.0
checking for references to /build in /nix/store/48xl1ixhz9gjhi6p0d2ipl9q1927g4qz-virt-viewer-7.0...
/nix/store/48xl1ixhz9gjhi6p0d2ipl9q1927g4qz-virt-viewer-7.0
```
