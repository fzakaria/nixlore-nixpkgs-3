From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.10 -> 0.18.11
Date: Fri, 11 May 2018 13:36:05 +0000
Message-ID: <40346.c388365447@nixpkgs.nixlore.dev>
In-Reply-To: <40346@nixpkgs.nixlore.dev>
References: <40346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40346#issuecomment-388365447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40346&attempt_id=5a7696fb-6810-472e-a482-bff42905e89c)

Attempted: libraw

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9yyqkng1lx40l2iily828a71a31b0xnl-libraw-0.18.11-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9yyqkng1lx40l2iily828a71a31b0xnl-libraw-0.18.11-dev/lib
patching script interpreter paths in /nix/store/9yyqkng1lx40l2iily828a71a31b0xnl-libraw-0.18.11-dev
checking for references to /build in /nix/store/9yyqkng1lx40l2iily828a71a31b0xnl-libraw-0.18.11-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/fxxp7r3y0g6px5p1i9h991zfqfhdgxcq-libraw-0.18.11-doc
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fxxp7r3y0g6px5p1i9h991zfqfhdgxcq-libraw-0.18.11-doc
checking for references to /build in /nix/store/fxxp7r3y0g6px5p1i9h991zfqfhdgxcq-libraw-0.18.11-doc...
/nix/store/sfh4c09zr1vyi99zslm6iqq1kdsfmdym-libraw-0.18.11
```
