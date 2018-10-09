From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex: grab simple upstream patch so it reports the right version
Date: Tue, 09 Oct 2018 01:00:23 +0000
Message-ID: <48088.c428025281@nixpkgs.nixlore.dev>
In-Reply-To: <48088@nixpkgs.nixlore.dev>
References: <48088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48088#issuecomment-428025281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48088&attempt_id=99a13329-180c-48c4-b9c9-fa09e01f2968)

Attempted: dex

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/i5f3cr69n11rlxbpr4k4mhj7ni38g520-dex-0.8.0/man to /nix/store/i5f3cr69n11rlxbpr4k4mhj7ni38g520-dex-0.8.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/i5f3cr69n11rlxbpr4k4mhj7ni38g520-dex-0.8.0
gzipping man pages under /nix/store/i5f3cr69n11rlxbpr4k4mhj7ni38g520-dex-0.8.0/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i5f3cr69n11rlxbpr4k4mhj7ni38g520-dex-0.8.0/bin
patching script interpreter paths in /nix/store/i5f3cr69n11rlxbpr4k4mhj7ni38g520-dex-0.8.0
/nix/store/i5f3cr69n11rlxbpr4k4mhj7ni38g520-dex-0.8.0/bin/dex: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/1c4zshbxizcsvyj46fwf5jj10h41wf6i-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/i5f3cr69n11rlxbpr4k4mhj7ni38g520-dex-0.8.0...
/nix/store/i5f3cr69n11rlxbpr4k4mhj7ni38g520-dex-0.8.0
```
