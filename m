From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickserve: init at 2018
Date: Tue, 09 Oct 2018 23:40:22 +0000
Message-ID: <48083.c428389508@nixpkgs.nixlore.dev>
In-Reply-To: <48083@nixpkgs.nixlore.dev>
References: <48083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48083#issuecomment-428389508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48083&attempt_id=4fddd6a0-d196-4e04-b025-b70431000a95)

Attempted: quickserve

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d8559cxss0lrs24vpqiha3lrc1v3yhyw-quickserve
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8559cxss0lrs24vpqiha3lrc1v3yhyw-quickserve/bin
patching script interpreter paths in /nix/store/d8559cxss0lrs24vpqiha3lrc1v3yhyw-quickserve
checking for references to /build in /nix/store/d8559cxss0lrs24vpqiha3lrc1v3yhyw-quickserve...
/nix/store/d8559cxss0lrs24vpqiha3lrc1v3yhyw-quickserve
```
