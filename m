From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskrsync: init at 20170927
Date: Tue, 06 Feb 2018 21:20:14 +0000
Message-ID: <33237.c363568186@nixpkgs.nixlore.dev>
In-Reply-To: <33237@nixpkgs.nixlore.dev>
References: <33237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33237#issuecomment-363568186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33237&attempt_id=none)

Partial log (click to expand)
```
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/39zqcq6a6n0dbqwxhjm6ysni0xabhql1-diskrsync-unstable-2018-02-03-bin/bin 
patching script interpreter paths in /nix/store/39zqcq6a6n0dbqwxhjm6ysni0xabhql1-diskrsync-unstable-2018-02-03-bin
checking for references to /tmp/nix-build-diskrsync-unstable-2018-02-03.drv-0 in /nix/store/39zqcq6a6n0dbqwxhjm6ysni0xabhql1-diskrsync-unstable-2018-02-03-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/h229q6mf242f6bxixqpqb16vsp7p3jxd-diskrsync-unstable-2018-02-03
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/h229q6mf242f6bxixqpqb16vsp7p3jxd-diskrsync-unstable-2018-02-03
checking for references to /tmp/nix-build-diskrsync-unstable-2018-02-03.drv-0 in /nix/store/h229q6mf242f6bxixqpqb16vsp7p3jxd-diskrsync-unstable-2018-02-03...
/nix/store/39zqcq6a6n0dbqwxhjm6ysni0xabhql1-diskrsync-unstable-2018-02-03-bin
```
