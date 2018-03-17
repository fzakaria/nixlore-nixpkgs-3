From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] givaro: 4.0.2 -> 4.0.4
Date: Sat, 17 Mar 2018 15:38:28 +0000
Message-ID: <36461.c373929381@nixpkgs.nixlore.dev>
In-Reply-To: <36461@nixpkgs.nixlore.dev>
References: <36461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36461#issuecomment-373929381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36461&attempt_id=6149e978-7e5b-494e-a23c-1fee1fc86a76)

Attempted: givaro

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/021x4bk5jkq8l3fyymwvbacc0qfwpq11-givaro-4.0.4
shrinking /nix/store/021x4bk5jkq8l3fyymwvbacc0qfwpq11-givaro-4.0.4/lib/libgivaro.so.9.0.2
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/021x4bk5jkq8l3fyymwvbacc0qfwpq11-givaro-4.0.4/lib  /nix/store/021x4bk5jkq8l3fyymwvbacc0qfwpq11-givaro-4.0.4/bin
patching script interpreter paths in /nix/store/021x4bk5jkq8l3fyymwvbacc0qfwpq11-givaro-4.0.4
/nix/store/021x4bk5jkq8l3fyymwvbacc0qfwpq11-givaro-4.0.4/bin/givaro-makefile: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/021x4bk5jkq8l3fyymwvbacc0qfwpq11-givaro-4.0.4/bin/givaro-config: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/021x4bk5jkq8l3fyymwvbacc0qfwpq11-givaro-4.0.4...
```
