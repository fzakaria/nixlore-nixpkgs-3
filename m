From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20180710 -> 20180815
Date: Wed, 15 Aug 2018 23:13:51 +0000
Message-ID: <45067.c413368694@nixpkgs.nixlore.dev>
In-Reply-To: <45067@nixpkgs.nixlore.dev>
References: <45067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45067#issuecomment-413368694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45067&attempt_id=d7efff5b-8b37-404f-bf04-161ebbff4a0e)

Attempted: eclib

Partial log (click to expand)
```
shrinking /nix/store/34nvj1j9q5w2hck7ws93ys4x5wcy3pvy-eclib-20180815/bin/reduce_cubics
shrinking /nix/store/34nvj1j9q5w2hck7ws93ys4x5wcy3pvy-eclib-20180815/bin/solve_legendre
shrinking /nix/store/34nvj1j9q5w2hck7ws93ys4x5wcy3pvy-eclib-20180815/bin/solve_conic
shrinking /nix/store/34nvj1j9q5w2hck7ws93ys4x5wcy3pvy-eclib-20180815/lib/libec.so.4.0.0
gzipping man pages under /nix/store/34nvj1j9q5w2hck7ws93ys4x5wcy3pvy-eclib-20180815/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/34nvj1j9q5w2hck7ws93ys4x5wcy3pvy-eclib-20180815/lib  /nix/store/34nvj1j9q5w2hck7ws93ys4x5wcy3pvy-eclib-20180815/bin
patching script interpreter paths in /nix/store/34nvj1j9q5w2hck7ws93ys4x5wcy3pvy-eclib-20180815
checking for references to /build in /nix/store/34nvj1j9q5w2hck7ws93ys4x5wcy3pvy-eclib-20180815...
/nix/store/34nvj1j9q5w2hck7ws93ys4x5wcy3pvy-eclib-20180815
```
