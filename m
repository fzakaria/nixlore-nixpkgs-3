From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freewheeling: 0.6.2 -> 0.6.4
Date: Sat, 07 Apr 2018 17:29:44 +0000
Message-ID: <38560.c379485924@nixpkgs.nixlore.dev>
In-Reply-To: <38560@nixpkgs.nixlore.dev>
References: <38560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38560#issuecomment-379485924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38560&attempt_id=6eebcf1e-912c-4711-b5d5-35c579495bb0)

Attempted: freewheeling

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qd05ii5n964wmzkf71mj76g23dxg9ycj-freewheeling-0.6.4
shrinking /nix/store/qd05ii5n964wmzkf71mj76g23dxg9ycj-freewheeling-0.6.4/bin/fweelin
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qd05ii5n964wmzkf71mj76g23dxg9ycj-freewheeling-0.6.4/bin
patching script interpreter paths in /nix/store/qd05ii5n964wmzkf71mj76g23dxg9ycj-freewheeling-0.6.4
checking for references to /build in /nix/store/qd05ii5n964wmzkf71mj76g23dxg9ycj-freewheeling-0.6.4...
/nix/store/qd05ii5n964wmzkf71mj76g23dxg9ycj-freewheeling-0.6.4
```
