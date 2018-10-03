From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softhsm: 2.4.0 -> 2.5.0
Date: Wed, 03 Oct 2018 09:28:35 +0000
Message-ID: <47727.c426570379@nixpkgs.nixlore.dev>
In-Reply-To: <47727@nixpkgs.nixlore.dev>
References: <47727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47727#issuecomment-426570379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47727&attempt_id=9b0a886a-a904-404b-bdc1-e625075c4670)

Attempted: softhsm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pavia0rjkfnx04q154s0isajjr4k3j8r-softhsm-2.5.0
shrinking /nix/store/pavia0rjkfnx04q154s0isajjr4k3j8r-softhsm-2.5.0/lib/softhsm/libsofthsm2.so
shrinking /nix/store/pavia0rjkfnx04q154s0isajjr4k3j8r-softhsm-2.5.0/bin/softhsm2-dump-file
shrinking /nix/store/pavia0rjkfnx04q154s0isajjr4k3j8r-softhsm-2.5.0/bin/softhsm2-keyconv
shrinking /nix/store/pavia0rjkfnx04q154s0isajjr4k3j8r-softhsm-2.5.0/bin/softhsm2-util
gzipping man pages under /nix/store/pavia0rjkfnx04q154s0isajjr4k3j8r-softhsm-2.5.0/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pavia0rjkfnx04q154s0isajjr4k3j8r-softhsm-2.5.0/lib  /nix/store/pavia0rjkfnx04q154s0isajjr4k3j8r-softhsm-2.5.0/bin
patching script interpreter paths in /nix/store/pavia0rjkfnx04q154s0isajjr4k3j8r-softhsm-2.5.0
checking for references to /build in /nix/store/pavia0rjkfnx04q154s0isajjr4k3j8r-softhsm-2.5.0...
```
