From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msilbc: 2.0.3 -> 2.1.2
Date: Wed, 28 Feb 2018 02:01:32 +0000
Message-ID: <35907.c369094840@nixpkgs.nixlore.dev>
In-Reply-To: <35907@nixpkgs.nixlore.dev>
References: <35907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35907#issuecomment-369094840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35907&attempt_id=a45377c7-c881-4b95-8c12-3f33cd731be5)

Partial log (click to expand)
```
----------------------------------------------------------------------
make[1]: Leaving directory '/tmp/nix-build-msilbc-2.1.2.drv-0/msilbc-2.1.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/382shdj4qs6hl916ycw7ai4c7xz1sd40-msilbc-2.1.2
shrinking /nix/store/382shdj4qs6hl916ycw7ai4c7xz1sd40-msilbc-2.1.2/lib/mediastreamer/plugins/libmsilbc.so.0.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/382shdj4qs6hl916ycw7ai4c7xz1sd40-msilbc-2.1.2/lib 
patching script interpreter paths in /nix/store/382shdj4qs6hl916ycw7ai4c7xz1sd40-msilbc-2.1.2
checking for references to /tmp/nix-build-msilbc-2.1.2.drv-0 in /nix/store/382shdj4qs6hl916ycw7ai4c7xz1sd40-msilbc-2.1.2...
/nix/store/382shdj4qs6hl916ycw7ai4c7xz1sd40-msilbc-2.1.2
```
