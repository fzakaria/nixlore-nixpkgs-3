From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.8 -> 0.18.9
Date: Thu, 26 Apr 2018 19:12:00 +0000
Message-ID: <39537.c384757901@nixpkgs.nixlore.dev>
In-Reply-To: <39537@nixpkgs.nixlore.dev>
References: <39537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39537#issuecomment-384757901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39537&attempt_id=4f50ef98-083f-4290-99bc-c38880dee7bd)

Attempted: libraw

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/96zgai29sdqh8z87q32idmmgrcl8dj58-libraw-0.18.9-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/96zgai29sdqh8z87q32idmmgrcl8dj58-libraw-0.18.9-dev/lib
patching script interpreter paths in /nix/store/96zgai29sdqh8z87q32idmmgrcl8dj58-libraw-0.18.9-dev
checking for references to /build in /nix/store/96zgai29sdqh8z87q32idmmgrcl8dj58-libraw-0.18.9-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ns4nw0lkhlid7m0hjg52pwan6ksnwjf9-libraw-0.18.9-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ns4nw0lkhlid7m0hjg52pwan6ksnwjf9-libraw-0.18.9-doc
checking for references to /build in /nix/store/ns4nw0lkhlid7m0hjg52pwan6ksnwjf9-libraw-0.18.9-doc...
/nix/store/87k97dwlfma7hj6yrsyw7av631pzk3bh-libraw-0.18.9
```
