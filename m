From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: explicitly search libGL path as fallback
Date: Mon, 02 Apr 2018 17:47:37 +0000
Message-ID: <38168.c377991439@nixpkgs.nixlore.dev>
In-Reply-To: <38168@nixpkgs.nixlore.dev>
References: <38168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38168#issuecomment-377991439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38168&attempt_id=73f32fea-1f96-4875-b20d-c5de7ac3496c)

Attempted: epoxy

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h20xayk66zrfxh90yf4v1h3l3pf40k2d-epoxy-1.5.0/lib
patching script interpreter paths in /nix/store/h20xayk66zrfxh90yf4v1h3l3pf40k2d-epoxy-1.5.0
checking for references to /build in /nix/store/h20xayk66zrfxh90yf4v1h3l3pf40k2d-epoxy-1.5.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/4z8mvpdjpjsx6r6rhr5bqxfa4fbyvah2-epoxy-1.5.0-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4z8mvpdjpjsx6r6rhr5bqxfa4fbyvah2-epoxy-1.5.0-dev/lib
patching script interpreter paths in /nix/store/4z8mvpdjpjsx6r6rhr5bqxfa4fbyvah2-epoxy-1.5.0-dev
checking for references to /build in /nix/store/4z8mvpdjpjsx6r6rhr5bqxfa4fbyvah2-epoxy-1.5.0-dev...
/nix/store/h20xayk66zrfxh90yf4v1h3l3pf40k2d-epoxy-1.5.0
```
