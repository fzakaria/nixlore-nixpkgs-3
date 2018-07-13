From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s4cmd: init at 2.0.1
Date: Fri, 13 Jul 2018 03:10:55 +0000
Message-ID: <43459.c404712808@nixpkgs.nixlore.dev>
In-Reply-To: <43459@nixpkgs.nixlore.dev>
References: <43459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43459#issuecomment-404712808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43459&attempt_id=95386adf-b8df-4da6-af14-6be6f23a4ba6)

Attempted: s4cmd

Partial log (click to expand)
```
Successfully installed s4cmd-2.0.1
/build/s4cmd-2.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y6mz44hl9cfiwzdj53d4x6j5w6fbz682-s4cmd-2.0.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y6mz44hl9cfiwzdj53d4x6j5w6fbz682-s4cmd-2.0.1/lib  /nix/store/y6mz44hl9cfiwzdj53d4x6j5w6fbz682-s4cmd-2.0.1/bin
patching script interpreter paths in /nix/store/y6mz44hl9cfiwzdj53d4x6j5w6fbz682-s4cmd-2.0.1
checking for references to /build in /nix/store/y6mz44hl9cfiwzdj53d4x6j5w6fbz682-s4cmd-2.0.1...
wrapping `/nix/store/y6mz44hl9cfiwzdj53d4x6j5w6fbz682-s4cmd-2.0.1/bin/s4cmd.py'...
/nix/store/y6mz44hl9cfiwzdj53d4x6j5w6fbz682-s4cmd-2.0.1
```
