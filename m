From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.13.0 -> 1.14.0
Date: Thu, 08 Mar 2018 15:34:15 +0000
Message-ID: <36486.c371523253@nixpkgs.nixlore.dev>
In-Reply-To: <36486@nixpkgs.nixlore.dev>
References: <36486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36486#issuecomment-371523253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36486&attempt_id=b2d12a77-8b0b-4488-88f7-f6aefe5f4904)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-c-ares-1.14.0.drv-0/c-ares-1.14.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0azgccv236s0l92yfyxx7rbh8nci8g2z-c-ares-1.14.0
shrinking /nix/store/0azgccv236s0l92yfyxx7rbh8nci8g2z-c-ares-1.14.0/lib/libcares.so.2.2.0
gzipping man pages under /nix/store/0azgccv236s0l92yfyxx7rbh8nci8g2z-c-ares-1.14.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0azgccv236s0l92yfyxx7rbh8nci8g2z-c-ares-1.14.0/lib 
patching script interpreter paths in /nix/store/0azgccv236s0l92yfyxx7rbh8nci8g2z-c-ares-1.14.0
checking for references to /tmp/nix-build-c-ares-1.14.0.drv-0 in /nix/store/0azgccv236s0l92yfyxx7rbh8nci8g2z-c-ares-1.14.0...
/nix/store/0azgccv236s0l92yfyxx7rbh8nci8g2z-c-ares-1.14.0
```
