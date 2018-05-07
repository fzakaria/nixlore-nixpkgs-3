From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.9 -> 0.18.10
Date: Mon, 07 May 2018 09:40:48 +0000
Message-ID: <40094.c387013763@nixpkgs.nixlore.dev>
In-Reply-To: <40094@nixpkgs.nixlore.dev>
References: <40094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40094#issuecomment-387013763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40094&attempt_id=77763e7b-048f-4e6c-8510-5d84874cf51b)

Attempted: libraw

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l6qq4p0al8m5x5jdby51bzab9lq0da5i-libraw-0.18.10-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6qq4p0al8m5x5jdby51bzab9lq0da5i-libraw-0.18.10-dev/lib
patching script interpreter paths in /nix/store/l6qq4p0al8m5x5jdby51bzab9lq0da5i-libraw-0.18.10-dev
checking for references to /build in /nix/store/l6qq4p0al8m5x5jdby51bzab9lq0da5i-libraw-0.18.10-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/sdjm7j0qjss0cxs4vcg8j4kbyzs46s35-libraw-0.18.10-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sdjm7j0qjss0cxs4vcg8j4kbyzs46s35-libraw-0.18.10-doc
checking for references to /build in /nix/store/sdjm7j0qjss0cxs4vcg8j4kbyzs46s35-libraw-0.18.10-doc...
/nix/store/2x920hvy7c1w6m9jv3w592ksj4vmnpyj-libraw-0.18.10
```
