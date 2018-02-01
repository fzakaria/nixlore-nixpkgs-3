From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.33 -> 0.34
Date: Thu, 01 Feb 2018 01:15:37 +0000
Message-ID: <34478.c362125965@nixpkgs.nixlore.dev>
In-Reply-To: <34478@nixpkgs.nixlore.dev>
References: <34478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34478#issuecomment-362125965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34478&attempt_id=none)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z7wkjbwjb7my3i54j6m2538ib5m1c0bj-spectre-meltdown-checker-0.34
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7wkjbwjb7my3i54j6m2538ib5m1c0bj-spectre-meltdown-checker-0.34/lib  /nix/store/z7wkjbwjb7my3i54j6m2538ib5m1c0bj-spectre-meltdown-checker-0.34/bin 
patching script interpreter paths in /nix/store/z7wkjbwjb7my3i54j6m2538ib5m1c0bj-spectre-meltdown-checker-0.34
/nix/store/z7wkjbwjb7my3i54j6m2538ib5m1c0bj-spectre-meltdown-checker-0.34/lib/spectre-meltdown-checker.sh: interpreter directive changed from " /bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-spectre-meltdown-checker-0.34.drv-0 in /nix/store/z7wkjbwjb7my3i54j6m2538ib5m1c0bj-spectre-meltdown-checker-0.34...
/nix/store/z7wkjbwjb7my3i54j6m2538ib5m1c0bj-spectre-meltdown-checker-0.34
```
