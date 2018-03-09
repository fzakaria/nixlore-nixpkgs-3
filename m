From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.24.0 -> 1.31.0
Date: Fri, 09 Mar 2018 10:44:00 +0000
Message-ID: <36625.c371778394@nixpkgs.nixlore.dev>
In-Reply-To: <36625@nixpkgs.nixlore.dev>
References: <36625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36625#issuecomment-371778394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36625&attempt_id=d3c0cb33-5f5a-45f5-999f-0a71907b55c5)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/dij7z87kv3lqzin1scahb5mdy42q0xrn-nghttp2-1.31.0-bin/bin
patching script interpreter paths in /nix/store/dij7z87kv3lqzin1scahb5mdy42q0xrn-nghttp2-1.31.0-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/rdn8bz1prx8yqz7pavwc07v5pjb2saq3-nghttp2-1.31.0
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/64nqikw064bw2jzph2jh4l95dcl2bvy3-nghttp2-1.31.0-dev/lib
patching script interpreter paths in /nix/store/64nqikw064bw2jzph2jh4l95dcl2bvy3-nghttp2-1.31.0-dev
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nf3dxjkcsn7bgzgf1ddcj4cycyg7v56a-nghttp2-1.31.0-lib/lib
patching script interpreter paths in /nix/store/nf3dxjkcsn7bgzgf1ddcj4cycyg7v56a-nghttp2-1.31.0-lib
```
