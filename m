From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] franz, maxx: switch to autoPatchelfHook
Date: Fri, 18 May 2018 16:20:37 +0000
Message-ID: <40703.c390259012@nixpkgs.nixlore.dev>
In-Reply-To: <40703@nixpkgs.nixlore.dev>
References: <40703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40703#issuecomment-390259012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40703&attempt_id=1866e1b2-31cf-4188-a2b0-7912b6b33206)

Attempted: franz

Partial log (click to expand)
```
searching for dependencies of /nix/store/bdxcjbbisqsx1zkqw5w2xzwx3sx1d2ph-franz-4.0.4/opt/franz/libffmpeg.so
searching for dependencies of /nix/store/bdxcjbbisqsx1zkqw5w2xzwx3sx1d2ph-franz-4.0.4/opt/franz/libnode.so
  libstdc++.so.6 -> found: /nix/store/vz5q4hi1rdc91llnrrd5dfvqw3xn4sgw-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/vz5q4hi1rdc91llnrrd5dfvqw3xn4sgw-gcc-7.3.0-lib/lib
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bdxcjbbisqsx1zkqw5w2xzwx3sx1d2ph-franz-4.0.4/bin
patching script interpreter paths in /nix/store/bdxcjbbisqsx1zkqw5w2xzwx3sx1d2ph-franz-4.0.4
checking for references to /build in /nix/store/bdxcjbbisqsx1zkqw5w2xzwx3sx1d2ph-franz-4.0.4...
file /nix/store/bdxcjbbisqsx1zkqw5w2xzwx3sx1d2ph-franz-4.0.4/opt/franz/Franz had a PT_GNU_STACK program header, converted
/nix/store/bdxcjbbisqsx1zkqw5w2xzwx3sx1d2ph-franz-4.0.4
```
