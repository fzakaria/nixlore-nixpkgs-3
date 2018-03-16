From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.9 -> 1.1.10
Date: Fri, 16 Mar 2018 18:21:51 +0000
Message-ID: <37185.c373802638@nixpkgs.nixlore.dev>
In-Reply-To: <37185@nixpkgs.nixlore.dev>
References: <37185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37185#issuecomment-373802638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37185&attempt_id=66818325-faea-4a9d-9d9c-69b4859c57c4)

Attempted: fluidsynth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5l85jsqp045cylc09d69pdw3cc2i2ghn-fluidsynth-1.1.10
shrinking /nix/store/5l85jsqp045cylc09d69pdw3cc2i2ghn-fluidsynth-1.1.10/bin/fluidsynth
shrinking /nix/store/5l85jsqp045cylc09d69pdw3cc2i2ghn-fluidsynth-1.1.10/lib64/libfluidsynth.so.1.7.1
gzipping man pages under /nix/store/5l85jsqp045cylc09d69pdw3cc2i2ghn-fluidsynth-1.1.10/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5l85jsqp045cylc09d69pdw3cc2i2ghn-fluidsynth-1.1.10/lib64  /nix/store/5l85jsqp045cylc09d69pdw3cc2i2ghn-fluidsynth-1.1.10/bin
patching script interpreter paths in /nix/store/5l85jsqp045cylc09d69pdw3cc2i2ghn-fluidsynth-1.1.10
checking for references to /build in /nix/store/5l85jsqp045cylc09d69pdw3cc2i2ghn-fluidsynth-1.1.10...
moving /nix/store/5l85jsqp045cylc09d69pdw3cc2i2ghn-fluidsynth-1.1.10/lib64/* to /nix/store/5l85jsqp045cylc09d69pdw3cc2i2ghn-fluidsynth-1.1.10/lib
/nix/store/5l85jsqp045cylc09d69pdw3cc2i2ghn-fluidsynth-1.1.10
```
