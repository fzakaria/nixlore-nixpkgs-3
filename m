From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.32.1 -> 2.33
Date: Tue, 06 Nov 2018 23:02:45 +0000
Message-ID: <49842.c436441342@nixpkgs.nixlore.dev>
In-Reply-To: <49842@nixpkgs.nixlore.dev>
References: <49842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49842#issuecomment-436441342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49842&attempt_id=95413cac-b671-424e-9df4-84f1da8121e7)

Attempted: utillinux

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/g4ki66n0hnk2w8yk75xfsdd02zkzqh1q-util-linux-2.33/lib
patching script interpreter paths in /nix/store/g4ki66n0hnk2w8yk75xfsdd02zkzqh1q-util-linux-2.33
/nix/store/g4ki66n0hnk2w8yk75xfsdd02zkzqh1q-util-linux-2.33/share/doc/util-linux/getopt/getopt-parse.bash: interpreter directive changed from "/bin/bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/g4ki66n0hnk2w8yk75xfsdd02zkzqh1q-util-linux-2.33...
shrinking RPATHs of ELF executables and libraries in /nix/store/3ral3iz04p3v7fmlj55xi21cxhbxkqh3-util-linux-2.33-man
gzipping man pages under /nix/store/3ral3iz04p3v7fmlj55xi21cxhbxkqh3-util-linux-2.33-man/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3ral3iz04p3v7fmlj55xi21cxhbxkqh3-util-linux-2.33-man
checking for references to /build in /nix/store/3ral3iz04p3v7fmlj55xi21cxhbxkqh3-util-linux-2.33-man...
/nix/store/qlw9m8dmk6fjl1ali1p0dsddgjw7vmiq-util-linux-2.33-bin
```
