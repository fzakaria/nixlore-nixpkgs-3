From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.8.8 -> 1.9.0
Date: Thu, 20 Sep 2018 23:14:17 +0000
Message-ID: <47049.c423363805@nixpkgs.nixlore.dev>
In-Reply-To: <47049@nixpkgs.nixlore.dev>
References: <47049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47049#issuecomment-423363805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47049&attempt_id=b5b391cb-40f6-42da-a4b2-900efc86d96f)

Attempted: harfbuzz

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jbfm5pybzx5qhm5ki6gwddc8qk905h36-harfbuzz-1.9.0-dev
shrinking /nix/store/jbfm5pybzx5qhm5ki6gwddc8qk905h36-harfbuzz-1.9.0-dev/bin/hb-ot-shape-closure
shrinking /nix/store/jbfm5pybzx5qhm5ki6gwddc8qk905h36-harfbuzz-1.9.0-dev/bin/hb-subset
shrinking /nix/store/jbfm5pybzx5qhm5ki6gwddc8qk905h36-harfbuzz-1.9.0-dev/bin/hb-shape
shrinking /nix/store/jbfm5pybzx5qhm5ki6gwddc8qk905h36-harfbuzz-1.9.0-dev/bin/hb-view
strip is /nix/store/842p712rvbhidp5bzvd5q9dkjpxrnhid-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jbfm5pybzx5qhm5ki6gwddc8qk905h36-harfbuzz-1.9.0-dev/lib  /nix/store/jbfm5pybzx5qhm5ki6gwddc8qk905h36-harfbuzz-1.9.0-dev/bin
patching script interpreter paths in /nix/store/jbfm5pybzx5qhm5ki6gwddc8qk905h36-harfbuzz-1.9.0-dev
checking for references to /build in /nix/store/jbfm5pybzx5qhm5ki6gwddc8qk905h36-harfbuzz-1.9.0-dev...
/nix/store/8d181krcv22ilh0r1j4vgmrl319ia65d-harfbuzz-1.9.0
```
