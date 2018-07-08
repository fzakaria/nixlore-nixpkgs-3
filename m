From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantailor-advanced: 1.0.14 -> 1.0.15
Date: Sun, 08 Jul 2018 01:32:28 +0000
Message-ID: <43162.c403254843@nixpkgs.nixlore.dev>
In-Reply-To: <43162@nixpkgs.nixlore.dev>
References: <43162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43162#issuecomment-403254843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43162&attempt_id=7ef44606-aedf-4c10-94d6-4226a5ba972c)

Attempted: scantailor-advanced

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/78mdcii1h335wzp3ak0hf1jn5sgw8pzq-scantailor-advanced-1.0.15
shrinking /nix/store/78mdcii1h335wzp3ak0hf1jn5sgw8pzq-scantailor-advanced-1.0.15/bin/scantailor
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/78mdcii1h335wzp3ak0hf1jn5sgw8pzq-scantailor-advanced-1.0.15/bin
patching script interpreter paths in /nix/store/78mdcii1h335wzp3ak0hf1jn5sgw8pzq-scantailor-advanced-1.0.15
checking for references to /build in /nix/store/78mdcii1h335wzp3ak0hf1jn5sgw8pzq-scantailor-advanced-1.0.15...
postPatchMkspecs
postPatchMkspecs
/nix/store/78mdcii1h335wzp3ak0hf1jn5sgw8pzq-scantailor-advanced-1.0.15
```
