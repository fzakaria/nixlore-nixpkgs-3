From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsstv: init 9.2.6
Date: Thu, 16 Aug 2018 00:57:53 +0000
Message-ID: <44323.c413387506@nixpkgs.nixlore.dev>
In-Reply-To: <44323@nixpkgs.nixlore.dev>
References: <44323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44323#issuecomment-413387506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44323&attempt_id=b0942d76-f805-4913-a4a0-898b0a0fe2c6)

Attempted: qsstv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1qwkqcv0z3y5niby0hm2px9j57k555mj-qsstv-9.2.6
shrinking /nix/store/1qwkqcv0z3y5niby0hm2px9j57k555mj-qsstv-9.2.6/bin/qsstv
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1qwkqcv0z3y5niby0hm2px9j57k555mj-qsstv-9.2.6/bin
patching script interpreter paths in /nix/store/1qwkqcv0z3y5niby0hm2px9j57k555mj-qsstv-9.2.6
checking for references to /build in /nix/store/1qwkqcv0z3y5niby0hm2px9j57k555mj-qsstv-9.2.6...
postPatchMkspecs
postPatchMkspecs
/nix/store/1qwkqcv0z3y5niby0hm2px9j57k555mj-qsstv-9.2.6
```
