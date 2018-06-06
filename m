From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ne: 3.0.1 -> 3.1.1
Date: Wed, 06 Jun 2018 07:10:02 +0000
Message-ID: <41536.c394964349@nixpkgs.nixlore.dev>
In-Reply-To: <41536@nixpkgs.nixlore.dev>
References: <41536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41536#issuecomment-394964349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41536&attempt_id=28c7ce7c-cd80-4c7f-9482-58135f928c5d)

Attempted: ne

Partial log (click to expand)
```
install-info --dir-file=/nix/store/3fg6chzj3d06c3vgdg6nm31s8wh0rcy7-ne-3.1.1/share/info/dir /nix/store/3fg6chzj3d06c3vgdg6nm31s8wh0rcy7-ne-3.1.1/share/info/ne.info.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3fg6chzj3d06c3vgdg6nm31s8wh0rcy7-ne-3.1.1
shrinking /nix/store/3fg6chzj3d06c3vgdg6nm31s8wh0rcy7-ne-3.1.1/bin/ne
gzipping man pages under /nix/store/3fg6chzj3d06c3vgdg6nm31s8wh0rcy7-ne-3.1.1/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3fg6chzj3d06c3vgdg6nm31s8wh0rcy7-ne-3.1.1/bin
patching script interpreter paths in /nix/store/3fg6chzj3d06c3vgdg6nm31s8wh0rcy7-ne-3.1.1
checking for references to /build in /nix/store/3fg6chzj3d06c3vgdg6nm31s8wh0rcy7-ne-3.1.1...
/nix/store/3fg6chzj3d06c3vgdg6nm31s8wh0rcy7-ne-3.1.1
```
