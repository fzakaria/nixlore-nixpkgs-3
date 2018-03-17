From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: 0.7 -> 0.8
Date: Sat, 17 Mar 2018 15:38:48 +0000
Message-ID: <37105.c373929412@nixpkgs.nixlore.dev>
In-Reply-To: <37105@nixpkgs.nixlore.dev>
References: <37105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37105#issuecomment-373929412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37105&attempt_id=dd9174b3-7016-4ba1-a203-6295b5397874)

Attempted: st

Partial log (click to expand)
```
Please see the README file regarding the terminfo entry of st.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5i8pscdvpas5l7axa6d1kp1jnhv0gf80-st-0.8
shrinking /nix/store/5i8pscdvpas5l7axa6d1kp1jnhv0gf80-st-0.8/bin/st
gzipping man pages under /nix/store/5i8pscdvpas5l7axa6d1kp1jnhv0gf80-st-0.8/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5i8pscdvpas5l7axa6d1kp1jnhv0gf80-st-0.8/bin
patching script interpreter paths in /nix/store/5i8pscdvpas5l7axa6d1kp1jnhv0gf80-st-0.8
checking for references to /build in /nix/store/5i8pscdvpas5l7axa6d1kp1jnhv0gf80-st-0.8...
/nix/store/5i8pscdvpas5l7axa6d1kp1jnhv0gf80-st-0.8
```
