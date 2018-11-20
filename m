From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 16:12:00 +0000
Message-ID: <50835.c440330116@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440330116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=12d3e1b9-a6aa-46d6-b63f-d09bde0d8ca6)

Attempted: direnv

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vcqgiw8wgq4ia9l1i9r28rzajk2pj83l-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/vcqgiw8wgq4ia9l1i9r28rzajk2pj83l-direnv-2.17.0-bin
checking for references to /build in /nix/store/vcqgiw8wgq4ia9l1i9r28rzajk2pj83l-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/16p1s8laaxibjjlznpfxygxb98giz2m3-direnv-2.17.0
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/16p1s8laaxibjjlznpfxygxb98giz2m3-direnv-2.17.0
checking for references to /build in /nix/store/16p1s8laaxibjjlznpfxygxb98giz2m3-direnv-2.17.0...
/nix/store/vcqgiw8wgq4ia9l1i9r28rzajk2pj83l-direnv-2.17.0-bin
```
