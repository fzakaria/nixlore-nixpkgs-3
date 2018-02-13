From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 7.0.0 -> 7.1.1
Date: Tue, 13 Feb 2018 11:51:39 +0000
Message-ID: <34924.c365244674@nixpkgs.nixlore.dev>
In-Reply-To: <34924@nixpkgs.nixlore.dev>
References: <34924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34924#issuecomment-365244674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34924&attempt_id=d80c5e13-41a1-4cbf-ba3f-d6466f44ceb3)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hb3vy23ay0shi03s9cg6y21dc4iydwjj-qpdf-7.1.1
shrinking /nix/store/hb3vy23ay0shi03s9cg6y21dc4iydwjj-qpdf-7.1.1/bin/zlib-flate
shrinking /nix/store/hb3vy23ay0shi03s9cg6y21dc4iydwjj-qpdf-7.1.1/bin/qpdf
shrinking /nix/store/hb3vy23ay0shi03s9cg6y21dc4iydwjj-qpdf-7.1.1/lib/libqpdf.so.18.2.1
gzipping man pages under /nix/store/hb3vy23ay0shi03s9cg6y21dc4iydwjj-qpdf-7.1.1/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hb3vy23ay0shi03s9cg6y21dc4iydwjj-qpdf-7.1.1/lib  /nix/store/hb3vy23ay0shi03s9cg6y21dc4iydwjj-qpdf-7.1.1/bin
patching script interpreter paths in /nix/store/hb3vy23ay0shi03s9cg6y21dc4iydwjj-qpdf-7.1.1
checking for references to /build in /nix/store/hb3vy23ay0shi03s9cg6y21dc4iydwjj-qpdf-7.1.1...
/nix/store/hb3vy23ay0shi03s9cg6y21dc4iydwjj-qpdf-7.1.1
```
