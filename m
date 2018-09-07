From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.10 -> 1.1.11
Date: Fri, 07 Sep 2018 06:21:51 +0000
Message-ID: <46288.c419335506@nixpkgs.nixlore.dev>
In-Reply-To: <46288@nixpkgs.nixlore.dev>
References: <46288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46288#issuecomment-419335506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46288&attempt_id=0c492ec4-cb35-402a-8b1c-ffe00ebfa921)

Attempted: fluidsynth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ckbl2ypaiz23gf4kzidhrm2j6fclqbdj-fluidsynth-1.1.11
shrinking /nix/store/ckbl2ypaiz23gf4kzidhrm2j6fclqbdj-fluidsynth-1.1.11/bin/fluidsynth
shrinking /nix/store/ckbl2ypaiz23gf4kzidhrm2j6fclqbdj-fluidsynth-1.1.11/lib64/libfluidsynth.so.1.7.2
gzipping man pages under /nix/store/ckbl2ypaiz23gf4kzidhrm2j6fclqbdj-fluidsynth-1.1.11/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ckbl2ypaiz23gf4kzidhrm2j6fclqbdj-fluidsynth-1.1.11/lib64  /nix/store/ckbl2ypaiz23gf4kzidhrm2j6fclqbdj-fluidsynth-1.1.11/bin
patching script interpreter paths in /nix/store/ckbl2ypaiz23gf4kzidhrm2j6fclqbdj-fluidsynth-1.1.11
checking for references to /build in /nix/store/ckbl2ypaiz23gf4kzidhrm2j6fclqbdj-fluidsynth-1.1.11...
moving /nix/store/ckbl2ypaiz23gf4kzidhrm2j6fclqbdj-fluidsynth-1.1.11/lib64/* to /nix/store/ckbl2ypaiz23gf4kzidhrm2j6fclqbdj-fluidsynth-1.1.11/lib
/nix/store/ckbl2ypaiz23gf4kzidhrm2j6fclqbdj-fluidsynth-1.1.11
```
