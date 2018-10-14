From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_27: 0.27.4 -> 0.27.5
Date: Sun, 14 Oct 2018 13:41:26 +0000
Message-ID: <48404.c429627433@nixpkgs.nixlore.dev>
In-Reply-To: <48404@nixpkgs.nixlore.dev>
References: <48404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48404#issuecomment-429627433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48404&attempt_id=1e196dfa-e09a-4b5f-82ef-5616226c8289)

Attempted: libgit2_0_27

Partial log (click to expand)
```
-- Installing: /nix/store/cs0d5p0c2y0ch8g6pc2phlnkqxl3v4m7-libgit2-0.27.5/include/git2/describe.h
-- Installing: /nix/store/cs0d5p0c2y0ch8g6pc2phlnkqxl3v4m7-libgit2-0.27.5/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cs0d5p0c2y0ch8g6pc2phlnkqxl3v4m7-libgit2-0.27.5
shrinking /nix/store/cs0d5p0c2y0ch8g6pc2phlnkqxl3v4m7-libgit2-0.27.5/lib/libgit2.so.0.27.5
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cs0d5p0c2y0ch8g6pc2phlnkqxl3v4m7-libgit2-0.27.5/lib
patching script interpreter paths in /nix/store/cs0d5p0c2y0ch8g6pc2phlnkqxl3v4m7-libgit2-0.27.5
checking for references to /build in /nix/store/cs0d5p0c2y0ch8g6pc2phlnkqxl3v4m7-libgit2-0.27.5...
/nix/store/cs0d5p0c2y0ch8g6pc2phlnkqxl3v4m7-libgit2-0.27.5
```
