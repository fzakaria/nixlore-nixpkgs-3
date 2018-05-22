From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.24.0 -> 1.31.0
Date: Tue, 22 May 2018 21:57:01 +0000
Message-ID: <36462.c391153922@nixpkgs.nixlore.dev>
In-Reply-To: <36462@nixpkgs.nixlore.dev>
References: <36462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36462#issuecomment-391153922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36462&attempt_id=303fe41a-5415-46a7-9ab1-e4091d992f88)

Attempted: nghttp2

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bg46nhiyij28rvwgw8s0riv499k366qk-nghttp2-1.31.0-dev/lib
patching script interpreter paths in /nix/store/bg46nhiyij28rvwgw8s0riv499k366qk-nghttp2-1.31.0-dev
checking for references to /build in /nix/store/bg46nhiyij28rvwgw8s0riv499k366qk-nghttp2-1.31.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/sdalj702a9sb7p1m7lqj0wngjpvjlgix-nghttp2-1.31.0-lib
shrinking /nix/store/sdalj702a9sb7p1m7lqj0wngjpvjlgix-nghttp2-1.31.0-lib/lib/libnghttp2.so.14.16.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sdalj702a9sb7p1m7lqj0wngjpvjlgix-nghttp2-1.31.0-lib/lib
patching script interpreter paths in /nix/store/sdalj702a9sb7p1m7lqj0wngjpvjlgix-nghttp2-1.31.0-lib
checking for references to /build in /nix/store/sdalj702a9sb7p1m7lqj0wngjpvjlgix-nghttp2-1.31.0-lib...
```
