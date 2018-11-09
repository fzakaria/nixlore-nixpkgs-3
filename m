From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblognorm: 2.0.5 -> 2.0.6
Date: Fri, 09 Nov 2018 20:25:08 +0000
Message-ID: <50063.c437484715@nixpkgs.nixlore.dev>
In-Reply-To: <50063@nixpkgs.nixlore.dev>
References: <50063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50063#issuecomment-437484715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50063&attempt_id=f5256e18-8a22-4f84-8801-7b23a430e576)

Attempted: liblognorm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/liblognorm-2.0.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h11f457fpcpw1ndaqinrsx4siywr2qg2-liblognorm-2.0.6
shrinking /nix/store/h11f457fpcpw1ndaqinrsx4siywr2qg2-liblognorm-2.0.6/lib/liblognorm.so.5.1.0
shrinking /nix/store/h11f457fpcpw1ndaqinrsx4siywr2qg2-liblognorm-2.0.6/bin/lognormalizer
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h11f457fpcpw1ndaqinrsx4siywr2qg2-liblognorm-2.0.6/lib  /nix/store/h11f457fpcpw1ndaqinrsx4siywr2qg2-liblognorm-2.0.6/bin
patching script interpreter paths in /nix/store/h11f457fpcpw1ndaqinrsx4siywr2qg2-liblognorm-2.0.6
checking for references to /build in /nix/store/h11f457fpcpw1ndaqinrsx4siywr2qg2-liblognorm-2.0.6...
/nix/store/h11f457fpcpw1ndaqinrsx4siywr2qg2-liblognorm-2.0.6
```
