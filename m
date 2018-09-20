From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glxinfo: 8.3.0 -> 8.4.0
Date: Thu, 20 Sep 2018 10:01:59 +0000
Message-ID: <46943.c423122805@nixpkgs.nixlore.dev>
In-Reply-To: <46943@nixpkgs.nixlore.dev>
References: <46943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46943#issuecomment-423122805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46943&attempt_id=0aa84d29-1d42-4a20-9581-eeb2ce9a11de)

Attempted: glxinfo

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/b48bplj4f0r9wrrrzhg9rayvig0d6296-glxinfo-8.4.0
shrinking /nix/store/b48bplj4f0r9wrrrzhg9rayvig0d6296-glxinfo-8.4.0/bin/es2gears
shrinking /nix/store/b48bplj4f0r9wrrrzhg9rayvig0d6296-glxinfo-8.4.0/bin/es2_info
shrinking /nix/store/b48bplj4f0r9wrrrzhg9rayvig0d6296-glxinfo-8.4.0/bin/glxgears
shrinking /nix/store/b48bplj4f0r9wrrrzhg9rayvig0d6296-glxinfo-8.4.0/bin/glxinfo
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b48bplj4f0r9wrrrzhg9rayvig0d6296-glxinfo-8.4.0/bin
patching script interpreter paths in /nix/store/b48bplj4f0r9wrrrzhg9rayvig0d6296-glxinfo-8.4.0
checking for references to /build in /nix/store/b48bplj4f0r9wrrrzhg9rayvig0d6296-glxinfo-8.4.0...
/nix/store/b48bplj4f0r9wrrrzhg9rayvig0d6296-glxinfo-8.4.0
```
