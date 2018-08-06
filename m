From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: 1.7.0 -> 1.7.2
Date: Mon, 06 Aug 2018 17:22:12 +0000
Message-ID: <44534.c410784410@nixpkgs.nixlore.dev>
In-Reply-To: <44534@nixpkgs.nixlore.dev>
References: <44534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44534#issuecomment-410784410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44534&attempt_id=a8b8b388-8b65-492d-949a-d091cf2bb22a)

Attempted: beam.packages.erlang.elixir_1_7

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wnfpxg14pvahqn309vla7vycm86kdjmy-elixir-1.7.2
gzipping man pages under /nix/store/wnfpxg14pvahqn309vla7vycm86kdjmy-elixir-1.7.2/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wnfpxg14pvahqn309vla7vycm86kdjmy-elixir-1.7.2/lib  /nix/store/wnfpxg14pvahqn309vla7vycm86kdjmy-elixir-1.7.2/bin
patching script interpreter paths in /nix/store/wnfpxg14pvahqn309vla7vycm86kdjmy-elixir-1.7.2
/nix/store/wnfpxg14pvahqn309vla7vycm86kdjmy-elixir-1.7.2/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/wnfpxg14pvahqn309vla7vycm86kdjmy-elixir-1.7.2/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/wnfpxg14pvahqn309vla7vycm86kdjmy-elixir-1.7.2/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wnfpxg14pvahqn309vla7vycm86kdjmy-elixir-1.7.2...
/nix/store/wnfpxg14pvahqn309vla7vycm86kdjmy-elixir-1.7.2
```
