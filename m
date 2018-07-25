From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build and install macOS App Bundle
Date: Wed, 25 Jul 2018 20:35:05 +0000
Message-ID: <43612.c407886682@nixpkgs.nixlore.dev>
In-Reply-To: <43612@nixpkgs.nixlore.dev>
References: <43612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43612#issuecomment-407886682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43612&attempt_id=a5b665c4-2dc7-4d06-adbf-c3f202c22984)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pl6v4bck0a7pi0hzz3k7qhzlxda5mfvd-mpv-0.29.0
shrinking /nix/store/pl6v4bck0a7pi0hzz3k7qhzlxda5mfvd-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/pl6v4bck0a7pi0hzz3k7qhzlxda5mfvd-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/pl6v4bck0a7pi0hzz3k7qhzlxda5mfvd-mpv-0.29.0/share/man/
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pl6v4bck0a7pi0hzz3k7qhzlxda5mfvd-mpv-0.29.0/lib  /nix/store/pl6v4bck0a7pi0hzz3k7qhzlxda5mfvd-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/pl6v4bck0a7pi0hzz3k7qhzlxda5mfvd-mpv-0.29.0
checking for references to /build in /nix/store/pl6v4bck0a7pi0hzz3k7qhzlxda5mfvd-mpv-0.29.0...
/nix/store/pl6v4bck0a7pi0hzz3k7qhzlxda5mfvd-mpv-0.29.0
```
