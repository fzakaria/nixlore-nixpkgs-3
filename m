From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MLDBM: init at 2.05
Date: Thu, 16 Aug 2018 11:29:06 +0000
Message-ID: <45096.c413514015@nixpkgs.nixlore.dev>
In-Reply-To: <45096@nixpkgs.nixlore.dev>
References: <45096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45096#issuecomment-413514015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45096&attempt_id=4f08e597-fa91-4867-b91c-c0983b9229fa)

Attempted: perlPackages.MLDBM

Partial log (click to expand)
```
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n92r2l9rzjzzsm4b4xs4mr69q41k65kf-perl-MLDBM-2.05/lib
patching script interpreter paths in /nix/store/n92r2l9rzjzzsm4b4xs4mr69q41k65kf-perl-MLDBM-2.05
checking for references to /build in /nix/store/n92r2l9rzjzzsm4b4xs4mr69q41k65kf-perl-MLDBM-2.05...
shrinking RPATHs of ELF executables and libraries in /nix/store/hm6w6i1hp4djrv0pwqq8vsv3i8g79665-perl-MLDBM-2.05-devdoc
gzipping man pages under /nix/store/hm6w6i1hp4djrv0pwqq8vsv3i8g79665-perl-MLDBM-2.05-devdoc/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hm6w6i1hp4djrv0pwqq8vsv3i8g79665-perl-MLDBM-2.05-devdoc
checking for references to /build in /nix/store/hm6w6i1hp4djrv0pwqq8vsv3i8g79665-perl-MLDBM-2.05-devdoc...
/nix/store/n92r2l9rzjzzsm4b4xs4mr69q41k65kf-perl-MLDBM-2.05
```
