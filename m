From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gshogi: init at 0.5.1
Date: Tue, 12 Jun 2018 10:10:14 +0000
Message-ID: <41840.c396538317@nixpkgs.nixlore.dev>
In-Reply-To: <41840@nixpkgs.nixlore.dev>
References: <41840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41840#issuecomment-396538317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41840&attempt_id=ab3dca90-8e92-4ccc-b003-06ba55fc3ce6)

Attempted: gshogi

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/msfh27584sg0psqw4qqx3bklqrbf0s9l-gshogi-0.5.1/bin/gshogi
shrinking RPATHs of ELF executables and libraries in /nix/store/msfh27584sg0psqw4qqx3bklqrbf0s9l-gshogi-0.5.1
shrinking /nix/store/msfh27584sg0psqw4qqx3bklqrbf0s9l-gshogi-0.5.1/lib/python3.6/site-packages/gshogi/engine.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
/nix/store/msfh27584sg0psqw4qqx3bklqrbf0s9l-gshogi-0.5.1
stripping (with command strip and flags -S) in /nix/store/msfh27584sg0psqw4qqx3bklqrbf0s9l-gshogi-0.5.1/lib  /nix/store/msfh27584sg0psqw4qqx3bklqrbf0s9l-gshogi-0.5.1/bin
patching script interpreter paths in /nix/store/msfh27584sg0psqw4qqx3bklqrbf0s9l-gshogi-0.5.1
checking for references to /build in /nix/store/msfh27584sg0psqw4qqx3bklqrbf0s9l-gshogi-0.5.1...
wrapping `/nix/store/msfh27584sg0psqw4qqx3bklqrbf0s9l-gshogi-0.5.1/bin/.gshogi-wrapped'...
```
