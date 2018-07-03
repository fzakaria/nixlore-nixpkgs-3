From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.12 -> 5.2.14
Date: Tue, 03 Jul 2018 20:14:24 +0000
Message-ID: <42934.c402279164@nixpkgs.nixlore.dev>
In-Reply-To: <42934@nixpkgs.nixlore.dev>
References: <42934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42934#issuecomment-402279164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42934&attempt_id=e2f36d60-cffb-45b8-aae4-30101ee7cee4)

Attempted: virtualbox

Partial log (click to expand)
```
wrong ELF type
shrinking /nix/store/6lnf0n4i8m2sqclxkw9h7b080a0iqgzl-virtualbox-5.2.14/libexec/virtualbox/VBoxKeyboard.so
shrinking RPATHs of ELF executables and libraries in /nix/store/9c2c4nl27y69hb0wai2ld9370c4vj5n2-virtualbox-5.2.14-modsrc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9c2c4nl27y69hb0wai2ld9370c4vj5n2-virtualbox-5.2.14-modsrc
/nix/store/9c2c4nl27y69hb0wai2ld9370c4vj5n2-virtualbox-5.2.14-modsrc/build_in_tmp: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9c2c4nl27y69hb0wai2ld9370c4vj5n2-virtualbox-5.2.14-modsrc...
shrinking RPATHs of ELF executables and libraries in /nix/store/9c2c4nl27y69hb0wai2ld9370c4vj5n2-virtualbox-5.2.14-modsrc
postPatchMkspecs
/nix/store/6lnf0n4i8m2sqclxkw9h7b080a0iqgzl-virtualbox-5.2.14
```
