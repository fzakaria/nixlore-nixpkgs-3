From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Wed, 21 Mar 2018 19:22:57 +0000
Message-ID: <37589.c375065816@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375065816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=a708fbb1-91e5-40e4-af04-cadb7ec90a7e)

Attempted: lilypond

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/415ha8h5w50var3zw4bapd3kpgzqg7y6-lilypond-2.18.2
shrinking /nix/store/415ha8h5w50var3zw4bapd3kpgzqg7y6-lilypond-2.18.2/bin/.lilypond-wrapped
shrinking /nix/store/415ha8h5w50var3zw4bapd3kpgzqg7y6-lilypond-2.18.2/lib/lilypond/2.18.2/python/midi.so
gzipping man pages under /nix/store/415ha8h5w50var3zw4bapd3kpgzqg7y6-lilypond-2.18.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/415ha8h5w50var3zw4bapd3kpgzqg7y6-lilypond-2.18.2/lib  /nix/store/415ha8h5w50var3zw4bapd3kpgzqg7y6-lilypond-2.18.2/bin
patching script interpreter paths in /nix/store/415ha8h5w50var3zw4bapd3kpgzqg7y6-lilypond-2.18.2
checking for references to /build in /nix/store/415ha8h5w50var3zw4bapd3kpgzqg7y6-lilypond-2.18.2...
/nix/store/415ha8h5w50var3zw4bapd3kpgzqg7y6-lilypond-2.18.2
```
