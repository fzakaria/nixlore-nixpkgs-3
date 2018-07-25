From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: init 1.7.0
Date: Wed, 25 Jul 2018 22:38:41 +0000
Message-ID: <44111.c407918786@nixpkgs.nixlore.dev>
In-Reply-To: <44111@nixpkgs.nixlore.dev>
References: <44111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44111#issuecomment-407918786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44111&attempt_id=880032c6-5bac-4eb1-a271-6edcf6c7b29b)

Attempted: elixir

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jwcq094mvn68sglf2glj1gsqlmd53i43-elixir-1.6.5
gzipping man pages under /nix/store/jwcq094mvn68sglf2glj1gsqlmd53i43-elixir-1.6.5/share/man/
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jwcq094mvn68sglf2glj1gsqlmd53i43-elixir-1.6.5/lib  /nix/store/jwcq094mvn68sglf2glj1gsqlmd53i43-elixir-1.6.5/bin
patching script interpreter paths in /nix/store/jwcq094mvn68sglf2glj1gsqlmd53i43-elixir-1.6.5
/nix/store/jwcq094mvn68sglf2glj1gsqlmd53i43-elixir-1.6.5/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/sh"
/nix/store/jwcq094mvn68sglf2glj1gsqlmd53i43-elixir-1.6.5/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/sh"
/nix/store/jwcq094mvn68sglf2glj1gsqlmd53i43-elixir-1.6.5/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jwcq094mvn68sglf2glj1gsqlmd53i43-elixir-1.6.5...
/nix/store/jwcq094mvn68sglf2glj1gsqlmd53i43-elixir-1.6.5
```
