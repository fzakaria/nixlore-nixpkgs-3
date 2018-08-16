From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add license meta tags
Date: Thu, 16 Aug 2018 10:31:14 +0000
Message-ID: <45077.c413499682@nixpkgs.nixlore.dev>
In-Reply-To: <45077@nixpkgs.nixlore.dev>
References: <45077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45077#issuecomment-413499682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45077&attempt_id=1134bcf4-1cde-4e49-b7de-b957b2d42144)

Attempted: backintime-common, cron

The following builds were skipped because they don't evaluate on aarch64-linux: backintime, backintime-qt4

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ccff38a0mbvdl2i7hlka759g3hjhsd4j-backintime-common-1.1.24
gzipping man pages under /nix/store/ccff38a0mbvdl2i7hlka759g3hjhsd4j-backintime-common-1.1.24/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ccff38a0mbvdl2i7hlka759g3hjhsd4j-backintime-common-1.1.24/bin
patching script interpreter paths in /nix/store/ccff38a0mbvdl2i7hlka759g3hjhsd4j-backintime-common-1.1.24
/nix/store/ccff38a0mbvdl2i7hlka759g3hjhsd4j-backintime-common-1.1.24/bin/.backintime-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/ccff38a0mbvdl2i7hlka759g3hjhsd4j-backintime-common-1.1.24/bin/backintime-askpass: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ccff38a0mbvdl2i7hlka759g3hjhsd4j-backintime-common-1.1.24...
/nix/store/ccff38a0mbvdl2i7hlka759g3hjhsd4j-backintime-common-1.1.24
/nix/store/m147nbm8s0lr1mlvbbvq62bjgg3jp0bj-cron-4.1
```
