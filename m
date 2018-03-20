From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todolist: init at 0.8
Date: Tue, 20 Mar 2018 23:39:21 +0000
Message-ID: <37463.c374794010@nixpkgs.nixlore.dev>
In-Reply-To: <37463@nixpkgs.nixlore.dev>
References: <37463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37463#issuecomment-374794010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37463&attempt_id=0ac986f9-1400-4b8e-9c6c-bcc476bfb7f7)

Attempted: todolist

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ahha2b130n7sqlhwblvqgggx3842qid8-todolist-0.8-bin/bin
patching script interpreter paths in /nix/store/ahha2b130n7sqlhwblvqgggx3842qid8-todolist-0.8-bin
checking for references to /build in /nix/store/ahha2b130n7sqlhwblvqgggx3842qid8-todolist-0.8-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/zpjkf1zqsn1snmpwyldyrsi7l8cbp02b-todolist-0.8
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/zpjkf1zqsn1snmpwyldyrsi7l8cbp02b-todolist-0.8
/nix/store/zpjkf1zqsn1snmpwyldyrsi7l8cbp02b-todolist-0.8/share/go/src/github.com/gammons/todolist/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/zpjkf1zqsn1snmpwyldyrsi7l8cbp02b-todolist-0.8/share/go/src/github.com/gammons/todolist/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/zpjkf1zqsn1snmpwyldyrsi7l8cbp02b-todolist-0.8...
/nix/store/ahha2b130n7sqlhwblvqgggx3842qid8-todolist-0.8-bin
```
