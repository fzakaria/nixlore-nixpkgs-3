From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity: fix build on darwin
Date: Fri, 16 Mar 2018 20:34:29 +0000
Message-ID: <36992.c373837243@nixpkgs.nixlore.dev>
In-Reply-To: <36992@nixpkgs.nixlore.dev>
References: <36992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36992#issuecomment-373837243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36992&attempt_id=467ae36a-77c5-4e93-b4e9-e2d2c4f534e0)

Attempted: stabber, profanity

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5ps5kzxy3x6l0nk4zfdfh02dhqmab5sa-profanity-0.5.1
shrinking /nix/store/5ps5kzxy3x6l0nk4zfdfh02dhqmab5sa-profanity-0.5.1/bin/profanity
shrinking /nix/store/5ps5kzxy3x6l0nk4zfdfh02dhqmab5sa-profanity-0.5.1/lib/libprofanity.so
gzipping man pages under /nix/store/5ps5kzxy3x6l0nk4zfdfh02dhqmab5sa-profanity-0.5.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ps5kzxy3x6l0nk4zfdfh02dhqmab5sa-profanity-0.5.1/lib  /nix/store/5ps5kzxy3x6l0nk4zfdfh02dhqmab5sa-profanity-0.5.1/bin
patching script interpreter paths in /nix/store/5ps5kzxy3x6l0nk4zfdfh02dhqmab5sa-profanity-0.5.1
checking for references to /build in /nix/store/5ps5kzxy3x6l0nk4zfdfh02dhqmab5sa-profanity-0.5.1...
/nix/store/xk0vx3gzqvb3nrnfij1jal38wbikmc31-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4
/nix/store/5ps5kzxy3x6l0nk4zfdfh02dhqmab5sa-profanity-0.5.1
```
