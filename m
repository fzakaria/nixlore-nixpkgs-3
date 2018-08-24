From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlscan: 0.8.9 -> 0.9.0
Date: Fri, 24 Aug 2018 02:13:17 +0000
Message-ID: <45532.c415629687@nixpkgs.nixlore.dev>
In-Reply-To: <45532@nixpkgs.nixlore.dev>
References: <45532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45532#issuecomment-415629687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45532&attempt_id=909710a6-26ec-41ed-aed3-1dded99af72a)

Attempted: urlscan

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xjcq2mra34wp9fsd4gv8d5h2a0hmgngl-urlscan-0.9.0
gzipping man pages under /nix/store/xjcq2mra34wp9fsd4gv8d5h2a0hmgngl-urlscan-0.9.0/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/xjcq2mra34wp9fsd4gv8d5h2a0hmgngl-urlscan-0.9.0/lib  /nix/store/xjcq2mra34wp9fsd4gv8d5h2a0hmgngl-urlscan-0.9.0/bin
patching script interpreter paths in /nix/store/xjcq2mra34wp9fsd4gv8d5h2a0hmgngl-urlscan-0.9.0
checking for references to /build in /nix/store/xjcq2mra34wp9fsd4gv8d5h2a0hmgngl-urlscan-0.9.0...
wrapping `/nix/store/xjcq2mra34wp9fsd4gv8d5h2a0hmgngl-urlscan-0.9.0/bin/urlscan'...
/nix/store/xjcq2mra34wp9fsd4gv8d5h2a0hmgngl-urlscan-0.9.0
```
