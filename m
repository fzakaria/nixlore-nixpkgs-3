From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chessx: 1.4.0 -> 1.4.6
Date: Thu, 08 Mar 2018 16:16:47 +0000
Message-ID: <36498.c371537095@nixpkgs.nixlore.dev>
In-Reply-To: <36498@nixpkgs.nixlore.dev>
References: <36498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36498#issuecomment-371537095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36498&attempt_id=2a06864c-ae1f-4dd5-8999-6baa4d354784)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3xbms61d43pqc8vwv0y2ikcbf5a6syzj-chessx-1.4.6
shrinking /nix/store/3xbms61d43pqc8vwv0y2ikcbf5a6syzj-chessx-1.4.6/bin/chessx
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3xbms61d43pqc8vwv0y2ikcbf5a6syzj-chessx-1.4.6/bin
patching script interpreter paths in /nix/store/3xbms61d43pqc8vwv0y2ikcbf5a6syzj-chessx-1.4.6
checking for references to /build in /nix/store/3xbms61d43pqc8vwv0y2ikcbf5a6syzj-chessx-1.4.6...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/3xbms61d43pqc8vwv0y2ikcbf5a6syzj-chessx-1.4.6
```
