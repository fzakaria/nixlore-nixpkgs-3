From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxHash: 0.6.3.20171018 -> 0.6.4.20171222
Date: Sat, 21 Apr 2018 19:40:08 +0000
Message-ID: <39109.c383324431@nixpkgs.nixlore.dev>
In-Reply-To: <39109@nixpkgs.nixlore.dev>
References: <39109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39109#issuecomment-383324431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39109&attempt_id=981e9ccd-f0fc-4e78-b503-fdd17258c7cd)

Attempted: xxHash

Partial log (click to expand)
```
gzipping man pages under /nix/store/83brbp498pmhcbf88yw2w85c7bicgcn2-xxHash-0.6.4.20171222/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/83brbp498pmhcbf88yw2w85c7bicgcn2-xxHash-0.6.4.20171222/lib  /nix/store/83brbp498pmhcbf88yw2w85c7bicgcn2-xxHash-0.6.4.20171222/bin
patching script interpreter paths in /nix/store/83brbp498pmhcbf88yw2w85c7bicgcn2-xxHash-0.6.4.20171222
checking for references to /build in /nix/store/83brbp498pmhcbf88yw2w85c7bicgcn2-xxHash-0.6.4.20171222...
shrinking RPATHs of ELF executables and libraries in /nix/store/k742j5ia83f8cypms6q7i2bvr062pf5p-xxHash-0.6.4.20171222-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k742j5ia83f8cypms6q7i2bvr062pf5p-xxHash-0.6.4.20171222-dev
checking for references to /build in /nix/store/k742j5ia83f8cypms6q7i2bvr062pf5p-xxHash-0.6.4.20171222-dev...
/nix/store/83brbp498pmhcbf88yw2w85c7bicgcn2-xxHash-0.6.4.20171222
```
