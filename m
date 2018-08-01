From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.33 -> 5.34
Date: Wed, 01 Aug 2018 07:34:15 +0000
Message-ID: <44295.c409479349@nixpkgs.nixlore.dev>
In-Reply-To: <44295@nixpkgs.nixlore.dev>
References: <44295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44295#issuecomment-409479349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44295&attempt_id=8dee5da7-f778-42c3-83f8-1cd9b144e1ac)

Attempted: file

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f1d2gyqyyframai96ibf5a3l1f8igy55-file-5.34
shrinking /nix/store/f1d2gyqyyframai96ibf5a3l1f8igy55-file-5.34/bin/file
shrinking /nix/store/f1d2gyqyyframai96ibf5a3l1f8igy55-file-5.34/lib/libmagic.so.1.0.0
gzipping man pages under /nix/store/f1d2gyqyyframai96ibf5a3l1f8igy55-file-5.34/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1d2gyqyyframai96ibf5a3l1f8igy55-file-5.34/lib  /nix/store/f1d2gyqyyframai96ibf5a3l1f8igy55-file-5.34/bin
patching script interpreter paths in /nix/store/f1d2gyqyyframai96ibf5a3l1f8igy55-file-5.34
checking for references to /build in /nix/store/f1d2gyqyyframai96ibf5a3l1f8igy55-file-5.34...
/nix/store/f1d2gyqyyframai96ibf5a3l1f8igy55-file-5.34
```
