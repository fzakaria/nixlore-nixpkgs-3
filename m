From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: 5.2.4 -> 5.2.5
Date: Mon, 08 Oct 2018 15:55:04 +0000
Message-ID: <48056.c427887441@nixpkgs.nixlore.dev>
In-Reply-To: <48056@nixpkgs.nixlore.dev>
References: <48056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48056#issuecomment-427887441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48056&attempt_id=00f0b8ab-5c7a-4455-88ea-73f04bff6917)

Attempted: gnuplot

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g9hms9aqcafbq52g4h07v206kxjmjl8c-gnuplot-5.2.5
shrinking /nix/store/g9hms9aqcafbq52g4h07v206kxjmjl8c-gnuplot-5.2.5/libexec/gnuplot/5.2/gnuplot_x11
shrinking /nix/store/g9hms9aqcafbq52g4h07v206kxjmjl8c-gnuplot-5.2.5/bin/.gnuplot-wrapped
gzipping man pages under /nix/store/g9hms9aqcafbq52g4h07v206kxjmjl8c-gnuplot-5.2.5/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g9hms9aqcafbq52g4h07v206kxjmjl8c-gnuplot-5.2.5/libexec  /nix/store/g9hms9aqcafbq52g4h07v206kxjmjl8c-gnuplot-5.2.5/bin
patching script interpreter paths in /nix/store/g9hms9aqcafbq52g4h07v206kxjmjl8c-gnuplot-5.2.5
checking for references to /build in /nix/store/g9hms9aqcafbq52g4h07v206kxjmjl8c-gnuplot-5.2.5...
```
