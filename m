From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 1.0.3 -> 1.1
Date: Thu, 30 Aug 2018 18:39:53 +0000
Message-ID: <45800.c417424753@nixpkgs.nixlore.dev>
In-Reply-To: <45800@nixpkgs.nixlore.dev>
References: <45800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45800#issuecomment-417424753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45800&attempt_id=a95cf7f0-3cbf-41c0-8880-5c0cbc91af2d)

Attempted: re2c

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/re2c'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/54v98hqp66zvpxqk32h3kgfm61lgbam2-re2c-1.1
shrinking /nix/store/54v98hqp66zvpxqk32h3kgfm61lgbam2-re2c-1.1/bin/re2c
gzipping man pages under /nix/store/54v98hqp66zvpxqk32h3kgfm61lgbam2-re2c-1.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/54v98hqp66zvpxqk32h3kgfm61lgbam2-re2c-1.1/bin
patching script interpreter paths in /nix/store/54v98hqp66zvpxqk32h3kgfm61lgbam2-re2c-1.1
checking for references to /build in /nix/store/54v98hqp66zvpxqk32h3kgfm61lgbam2-re2c-1.1...
/nix/store/54v98hqp66zvpxqk32h3kgfm61lgbam2-re2c-1.1
```
