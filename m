From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: set -Wno-error=array-bounds
Date: Sun, 13 May 2018 11:41:39 +0000
Message-ID: <40432.c388620652@nixpkgs.nixlore.dev>
In-Reply-To: <40432@nixpkgs.nixlore.dev>
References: <40432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40432#issuecomment-388620652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40432&attempt_id=eddfc0fb-0df8-4756-83f0-df90d95d822f)

Attempted: libglvnd

Partial log (click to expand)
```
strip is /nix/store/ks7k1wdljx2knaayzr528cwbj6v970km-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v7w3x640d024y5m5g79wagir1xgpfyxq-libglvnd-1.0.0/lib
patching script interpreter paths in /nix/store/v7w3x640d024y5m5g79wagir1xgpfyxq-libglvnd-1.0.0
checking for references to /build in /nix/store/v7w3x640d024y5m5g79wagir1xgpfyxq-libglvnd-1.0.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/bxcrjahdi2viwxgrnhbwvgr088w8xyyn-libglvnd-1.0.0-dev
strip is /nix/store/ks7k1wdljx2knaayzr528cwbj6v970km-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxcrjahdi2viwxgrnhbwvgr088w8xyyn-libglvnd-1.0.0-dev/lib
patching script interpreter paths in /nix/store/bxcrjahdi2viwxgrnhbwvgr088w8xyyn-libglvnd-1.0.0-dev
checking for references to /build in /nix/store/bxcrjahdi2viwxgrnhbwvgr088w8xyyn-libglvnd-1.0.0-dev...
/nix/store/v7w3x640d024y5m5g79wagir1xgpfyxq-libglvnd-1.0.0
```
