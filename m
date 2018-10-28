From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Sun, 28 Oct 2018 01:06:43 +0000
Message-ID: <48734.c433667885@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-433667885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=77692ef6-b3bc-4396-94a3-0dcedd910b9e)

Attempted: cairo

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jyfzjfzq9h7vjwm26b2nvsccp295m0ay-cairo-1.16.0-dev/lib  /nix/store/jyfzjfzq9h7vjwm26b2nvsccp295m0ay-cairo-1.16.0-dev/bin
patching script interpreter paths in /nix/store/jyfzjfzq9h7vjwm26b2nvsccp295m0ay-cairo-1.16.0-dev
/nix/store/jyfzjfzq9h7vjwm26b2nvsccp295m0ay-cairo-1.16.0-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jyfzjfzq9h7vjwm26b2nvsccp295m0ay-cairo-1.16.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/jk3yjpsqxwwmd0w95bhchqdq3mdi20yy-cairo-1.16.0-devdoc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jk3yjpsqxwwmd0w95bhchqdq3mdi20yy-cairo-1.16.0-devdoc
checking for references to /build in /nix/store/jk3yjpsqxwwmd0w95bhchqdq3mdi20yy-cairo-1.16.0-devdoc...
/nix/store/9m2bbdjhgzn1p0csm8r2wyfc1yxzq9gy-cairo-1.16.0
```
