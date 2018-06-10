From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loadwatch: init at 1.1
Date: Sun, 10 Jun 2018 18:51:38 +0000
Message-ID: <41674.c396072251@nixpkgs.nixlore.dev>
In-Reply-To: <41674@nixpkgs.nixlore.dev>
References: <41674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41674#issuecomment-396072251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41674&attempt_id=de61a2a1-7743-486b-b4ea-45cd310aadd2)

Attempted: loadwatch

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a8s8y1jj9ddwjzrabc4cdgicx1zbf3fp-loadwatch-1.1-1-g6d2544c
shrinking /nix/store/a8s8y1jj9ddwjzrabc4cdgicx1zbf3fp-loadwatch-1.1-1-g6d2544c/bin/lw-ctl
shrinking /nix/store/a8s8y1jj9ddwjzrabc4cdgicx1zbf3fp-loadwatch-1.1-1-g6d2544c/bin/loadwatch
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a8s8y1jj9ddwjzrabc4cdgicx1zbf3fp-loadwatch-1.1-1-g6d2544c/bin
patching script interpreter paths in /nix/store/a8s8y1jj9ddwjzrabc4cdgicx1zbf3fp-loadwatch-1.1-1-g6d2544c
checking for references to /build in /nix/store/a8s8y1jj9ddwjzrabc4cdgicx1zbf3fp-loadwatch-1.1-1-g6d2544c...
/nix/store/a8s8y1jj9ddwjzrabc4cdgicx1zbf3fp-loadwatch-1.1-1-g6d2544c
```
