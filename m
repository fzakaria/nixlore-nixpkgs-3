From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] radare2: 2.7.0 -> 2.8.0, radare2-cutter: 1.6 -> 1.7, refactor
Date: Tue, 21 Aug 2018 23:40:05 +0000
Message-ID: <44650.c414856633@nixpkgs.nixlore.dev>
In-Reply-To: <44650@nixpkgs.nixlore.dev>
References: <44650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44650#issuecomment-414856633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44650&attempt_id=7b394270-3638-421c-a47e-b9b9839629a5)

Attempted: radare2, radare2-cutter

Partial log (click to expand)
```
shrinking /nix/store/ccjb5qqdia84zm8ylmf1mka1r96c8lr6-radare2-2.8.0/bin/radare2
shrinking /nix/store/ccjb5qqdia84zm8ylmf1mka1r96c8lr6-radare2-2.8.0/bin/rasm2
shrinking /nix/store/ccjb5qqdia84zm8ylmf1mka1r96c8lr6-radare2-2.8.0/bin/rahash2
gzipping man pages under /nix/store/ccjb5qqdia84zm8ylmf1mka1r96c8lr6-radare2-2.8.0/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/ccjb5qqdia84zm8ylmf1mka1r96c8lr6-radare2-2.8.0/lib  /nix/store/ccjb5qqdia84zm8ylmf1mka1r96c8lr6-radare2-2.8.0/bin
patching script interpreter paths in /nix/store/ccjb5qqdia84zm8ylmf1mka1r96c8lr6-radare2-2.8.0
/nix/store/ccjb5qqdia84zm8ylmf1mka1r96c8lr6-radare2-2.8.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ccjb5qqdia84zm8ylmf1mka1r96c8lr6-radare2-2.8.0...
error: build of '/nix/store/zq9mx27725jpkk0kzrsrawn7xvrri37y-radare2-cutter-1.7.drv' failed
```
