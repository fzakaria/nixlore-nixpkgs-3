From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: 2.2.0 -> 2.3.0
Date: Mon, 19 Feb 2018 01:36:39 +0000
Message-ID: <35146.c366568984@nixpkgs.nixlore.dev>
In-Reply-To: <35146@nixpkgs.nixlore.dev>
References: <35146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35146#issuecomment-366568984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35146&attempt_id=435eab9f-2c30-43a8-b9cc-948523a623cb)

Partial log (click to expand)
```
shrinking /nix/store/1y7iabf6arzj607krb4i6k7sysprgy4z-radare2-2.3.0/lib/libr_asm.so.2.3.0
shrinking /nix/store/1y7iabf6arzj607krb4i6k7sysprgy4z-radare2-2.3.0/lib/libr_anal.so.2.3.0
gzipping man pages under /nix/store/1y7iabf6arzj607krb4i6k7sysprgy4z-radare2-2.3.0/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1y7iabf6arzj607krb4i6k7sysprgy4z-radare2-2.3.0/lib  /nix/store/1y7iabf6arzj607krb4i6k7sysprgy4z-radare2-2.3.0/bin
patching script interpreter paths in /nix/store/1y7iabf6arzj607krb4i6k7sysprgy4z-radare2-2.3.0
/nix/store/1y7iabf6arzj607krb4i6k7sysprgy4z-radare2-2.3.0/bin/ragg2-cc: interpreter directive changed from "/bin/sh" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/sh"
/nix/store/1y7iabf6arzj607krb4i6k7sysprgy4z-radare2-2.3.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/1y7iabf6arzj607krb4i6k7sysprgy4z-radare2-2.3.0...
/nix/store/1y7iabf6arzj607krb4i6k7sysprgy4z-radare2-2.3.0
```
