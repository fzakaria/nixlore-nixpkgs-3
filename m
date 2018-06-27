From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pHash: init at 0.9.4
Date: Wed, 27 Jun 2018 20:19:04 +0000
Message-ID: <42546.c400815375@nixpkgs.nixlore.dev>
In-Reply-To: <42546@nixpkgs.nixlore.dev>
References: <42546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42546#issuecomment-400815375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42546&attempt_id=95bb6b47-2109-4c1a-8d9d-7129d307aa05)

Attempted: phash

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/29xsx57fwrq4rdmasslsx57frr30xkl9-pHash-0.9.4
shrinking /nix/store/29xsx57fwrq4rdmasslsx57frr30xkl9-pHash-0.9.4/lib/libpHash.so.0.0.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/29xsx57fwrq4rdmasslsx57frr30xkl9-pHash-0.9.4/lib
patching script interpreter paths in /nix/store/29xsx57fwrq4rdmasslsx57frr30xkl9-pHash-0.9.4
checking for references to /build in /nix/store/29xsx57fwrq4rdmasslsx57frr30xkl9-pHash-0.9.4...
/nix/store/29xsx57fwrq4rdmasslsx57frr30xkl9-pHash-0.9.4
```
