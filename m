From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse: 0.2.99.3 -> 0.2.99.4
Date: Tue, 10 Apr 2018 19:33:55 +0000
Message-ID: <38699.c380220827@nixpkgs.nixlore.dev>
In-Reply-To: <38699@nixpkgs.nixlore.dev>
References: <38699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38699#issuecomment-380220827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38699&attempt_id=f3197fae-718a-4e3a-b2f2-b4369dec5b2e)

Attempted: synapse

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rz2wn4lpkdqhwyz0qk7g41j2ykqmsj1b-synapse-0.2.99.4
shrinking /nix/store/rz2wn4lpkdqhwyz0qk7g41j2ykqmsj1b-synapse-0.2.99.4/bin/synapse
gzipping man pages under /nix/store/rz2wn4lpkdqhwyz0qk7g41j2ykqmsj1b-synapse-0.2.99.4/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rz2wn4lpkdqhwyz0qk7g41j2ykqmsj1b-synapse-0.2.99.4/bin
patching script interpreter paths in /nix/store/rz2wn4lpkdqhwyz0qk7g41j2ykqmsj1b-synapse-0.2.99.4
checking for references to /build in /nix/store/rz2wn4lpkdqhwyz0qk7g41j2ykqmsj1b-synapse-0.2.99.4...
```
