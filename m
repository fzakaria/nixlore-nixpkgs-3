From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 1.83 -> 1.84
Date: Thu, 14 Jun 2018 15:46:51 +0000
Message-ID: <42020.c397343261@nixpkgs.nixlore.dev>
In-Reply-To: <42020@nixpkgs.nixlore.dev>
References: <42020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42020#issuecomment-397343261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42020&attempt_id=4a00789a-7415-4960-a3e8-5f85cf444cd5)

Attempted: cppcheck

Partial log (click to expand)
```
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/59sw6pav9ij3f3y94pw66r8g5z96gr3a-cppcheck-1.84/bin
patching script interpreter paths in /nix/store/59sw6pav9ij3f3y94pw66r8g5z96gr3a-cppcheck-1.84
checking for references to /build in /nix/store/59sw6pav9ij3f3y94pw66r8g5z96gr3a-cppcheck-1.84...
shrinking RPATHs of ELF executables and libraries in /nix/store/jyylszvdqq5v8zch6972vpwvmxh8ivdj-cppcheck-1.84-man
gzipping man pages under /nix/store/jyylszvdqq5v8zch6972vpwvmxh8ivdj-cppcheck-1.84-man/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jyylszvdqq5v8zch6972vpwvmxh8ivdj-cppcheck-1.84-man
checking for references to /build in /nix/store/jyylszvdqq5v8zch6972vpwvmxh8ivdj-cppcheck-1.84-man...
/nix/store/59sw6pav9ij3f3y94pw66r8g5z96gr3a-cppcheck-1.84
```
