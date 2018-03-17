From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.6.2 -> 1.6.4
Date: Sat, 17 Mar 2018 01:21:24 +0000
Message-ID: <37204.c373883308@nixpkgs.nixlore.dev>
In-Reply-To: <37204@nixpkgs.nixlore.dev>
References: <37204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37204#issuecomment-373883308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37204&attempt_id=fb5f139d-0240-48d4-9bd7-f19aaa97e294)

Attempted: elixir

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/30hk0h92ycm6sdx2ymd6jm3wjy8nqk1p-elixir-1.6.4
gzipping man pages under /nix/store/30hk0h92ycm6sdx2ymd6jm3wjy8nqk1p-elixir-1.6.4/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/30hk0h92ycm6sdx2ymd6jm3wjy8nqk1p-elixir-1.6.4/lib  /nix/store/30hk0h92ycm6sdx2ymd6jm3wjy8nqk1p-elixir-1.6.4/bin
patching script interpreter paths in /nix/store/30hk0h92ycm6sdx2ymd6jm3wjy8nqk1p-elixir-1.6.4
/nix/store/30hk0h92ycm6sdx2ymd6jm3wjy8nqk1p-elixir-1.6.4/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/30hk0h92ycm6sdx2ymd6jm3wjy8nqk1p-elixir-1.6.4/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/30hk0h92ycm6sdx2ymd6jm3wjy8nqk1p-elixir-1.6.4/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/30hk0h92ycm6sdx2ymd6jm3wjy8nqk1p-elixir-1.6.4...
/nix/store/30hk0h92ycm6sdx2ymd6jm3wjy8nqk1p-elixir-1.6.4
```
