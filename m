From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_11: check if we still need to set CC
Date: Thu, 22 Nov 2018 12:48:58 +0000
Message-ID: <50914.c441020844@nixpkgs.nixlore.dev>
In-Reply-To: <50914@nixpkgs.nixlore.dev>
References: <50914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50914#issuecomment-441020844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50914&attempt_id=bc6986d1-cb20-4061-ae21-0b4521d59859)

Attempted: go_1_11

Partial log (click to expand)
```

ALL TESTS PASSED
---
Installed Go for darwin/amd64 in /nix/store/zq3319by0l8p46cpw0slfv7khirm6sj0-go-1.11/share/go
Installed commands in /nix/store/zq3319by0l8p46cpw0slfv7khirm6sj0-go-1.11/share/go/bin
post-installation fixup
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zq3319by0l8p46cpw0slfv7khirm6sj0-go-1.11/bin
patching script interpreter paths in /nix/store/zq3319by0l8p46cpw0slfv7khirm6sj0-go-1.11
/nix/store/zq3319by0l8p46cpw0slfv7khirm6sj0-go-1.11
```
