From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsl: 2.4 -> 2.5
Date: Tue, 19 Jun 2018 18:55:48 +0000
Message-ID: <42256.c398507627@nixpkgs.nixlore.dev>
In-Reply-To: <42256@nixpkgs.nixlore.dev>
References: <42256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42256#issuecomment-398507627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42256&attempt_id=a20f2a23-07d1-4b0b-a127-f7ce8b8ea088)

Attempted: gsl

Partial log (click to expand)
```
shrinking /nix/store/kq22y7ddg42qsxnn8yrr6m2aw234p1j7-gsl-2.5/bin/gsl-histogram
shrinking /nix/store/kq22y7ddg42qsxnn8yrr6m2aw234p1j7-gsl-2.5/bin/gsl-randist
shrinking /nix/store/kq22y7ddg42qsxnn8yrr6m2aw234p1j7-gsl-2.5/lib/libgsl.so.23.1.0
shrinking /nix/store/kq22y7ddg42qsxnn8yrr6m2aw234p1j7-gsl-2.5/lib/libgslcblas.so.0.0.0
gzipping man pages under /nix/store/kq22y7ddg42qsxnn8yrr6m2aw234p1j7-gsl-2.5/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kq22y7ddg42qsxnn8yrr6m2aw234p1j7-gsl-2.5/lib  /nix/store/kq22y7ddg42qsxnn8yrr6m2aw234p1j7-gsl-2.5/bin
patching script interpreter paths in /nix/store/kq22y7ddg42qsxnn8yrr6m2aw234p1j7-gsl-2.5
/nix/store/kq22y7ddg42qsxnn8yrr6m2aw234p1j7-gsl-2.5/bin/gsl-config: interpreter directive changed from " /bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/kq22y7ddg42qsxnn8yrr6m2aw234p1j7-gsl-2.5...
```
