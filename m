From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.24.0 -> 1.31.0
Date: Tue, 22 May 2018 21:57:55 +0000
Message-ID: <36462.c391154143@nixpkgs.nixlore.dev>
In-Reply-To: <36462@nixpkgs.nixlore.dev>
References: <36462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36462#issuecomment-391154143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36462&attempt_id=6a110bbb-6790-4356-8ab6-786b93ee3915)

Attempted: nghttp2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hzc67ycbhqs0c5hin2qkaafsl95f1wy7-nghttp2-1.31.0-dev/lib
patching script interpreter paths in /nix/store/hzc67ycbhqs0c5hin2qkaafsl95f1wy7-nghttp2-1.31.0-dev
checking for references to /build in /nix/store/hzc67ycbhqs0c5hin2qkaafsl95f1wy7-nghttp2-1.31.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/9m6vx19ymcyj1k37wn76k83mkim4afd8-nghttp2-1.31.0-lib
shrinking /nix/store/9m6vx19ymcyj1k37wn76k83mkim4afd8-nghttp2-1.31.0-lib/lib/libnghttp2.so.14.16.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9m6vx19ymcyj1k37wn76k83mkim4afd8-nghttp2-1.31.0-lib/lib
patching script interpreter paths in /nix/store/9m6vx19ymcyj1k37wn76k83mkim4afd8-nghttp2-1.31.0-lib
checking for references to /build in /nix/store/9m6vx19ymcyj1k37wn76k83mkim4afd8-nghttp2-1.31.0-lib...
/nix/store/ml5kai55q4i5jmd3p9cc321djdncfwsg-nghttp2-1.31.0-bin
```
