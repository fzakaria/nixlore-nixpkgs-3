From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf: 3.5 -> 3.6
Date: Wed, 04 Jul 2018 06:49:24 +0000
Message-ID: <43002.c402380817@nixpkgs.nixlore.dev>
In-Reply-To: <43002@nixpkgs.nixlore.dev>
References: <43002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43002#issuecomment-402380817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43002&attempt_id=e5952269-4f41-4ead-96ae-def8608dd0c7)

Attempted: iperf

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x2p2h79cfy4bkr2655ckf5mq8z3bhfbp-iperf-3.6
shrinking /nix/store/x2p2h79cfy4bkr2655ckf5mq8z3bhfbp-iperf-3.6/bin/iperf3
shrinking /nix/store/x2p2h79cfy4bkr2655ckf5mq8z3bhfbp-iperf-3.6/lib/libiperf.so.0.0.0
gzipping man pages under /nix/store/x2p2h79cfy4bkr2655ckf5mq8z3bhfbp-iperf-3.6/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x2p2h79cfy4bkr2655ckf5mq8z3bhfbp-iperf-3.6/lib  /nix/store/x2p2h79cfy4bkr2655ckf5mq8z3bhfbp-iperf-3.6/bin
patching script interpreter paths in /nix/store/x2p2h79cfy4bkr2655ckf5mq8z3bhfbp-iperf-3.6
checking for references to /build in /nix/store/x2p2h79cfy4bkr2655ckf5mq8z3bhfbp-iperf-3.6...
/nix/store/x2p2h79cfy4bkr2655ckf5mq8z3bhfbp-iperf-3.6
```
