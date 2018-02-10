From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] afl: fix build, by switch to gcc as compiler
Date: Sat, 10 Feb 2018 07:45:35 +0000
Message-ID: <34802.c364633544@nixpkgs.nixlore.dev>
In-Reply-To: <34802@nixpkgs.nixlore.dev>
References: <34802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34802#issuecomment-364633544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34802&attempt_id=ec62b005-c441-44f8-a062-32b205378d3d)

Partial log (click to expand)
```
shrinking /nix/store/fd7j2k2h3vmnfalgw9wmfz4zxgs7wz4n-afl-2.52b/share/afl/testcases/others/elf/small_exec.elf
cannot find section .dynamic
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fd7j2k2h3vmnfalgw9wmfz4zxgs7wz4n-afl-2.52b/lib  /nix/store/fd7j2k2h3vmnfalgw9wmfz4zxgs7wz4n-afl-2.52b/bin
patching script interpreter paths in /nix/store/fd7j2k2h3vmnfalgw9wmfz4zxgs7wz4n-afl-2.52b
checking for references to /build in /nix/store/fd7j2k2h3vmnfalgw9wmfz4zxgs7wz4n-afl-2.52b...
wrong ELF type
wrong ELF type
cannot find section .dynamic
/nix/store/fd7j2k2h3vmnfalgw9wmfz4zxgs7wz4n-afl-2.52b
```
