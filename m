From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.6.2 -> 1.6.4
Date: Sat, 17 Mar 2018 01:22:43 +0000
Message-ID: <37204.c373883433@nixpkgs.nixlore.dev>
In-Reply-To: <37204@nixpkgs.nixlore.dev>
References: <37204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37204#issuecomment-373883433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37204&attempt_id=a52d813c-bf72-42e1-895e-db3cbb3328c7)

Attempted: elixir

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/abrm3s7aaichynvh8zzhcx3ysxv7mdp4-elixir-1.6.4
gzipping man pages under /nix/store/abrm3s7aaichynvh8zzhcx3ysxv7mdp4-elixir-1.6.4/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/abrm3s7aaichynvh8zzhcx3ysxv7mdp4-elixir-1.6.4/lib  /nix/store/abrm3s7aaichynvh8zzhcx3ysxv7mdp4-elixir-1.6.4/bin
patching script interpreter paths in /nix/store/abrm3s7aaichynvh8zzhcx3ysxv7mdp4-elixir-1.6.4
/nix/store/abrm3s7aaichynvh8zzhcx3ysxv7mdp4-elixir-1.6.4/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/abrm3s7aaichynvh8zzhcx3ysxv7mdp4-elixir-1.6.4/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/abrm3s7aaichynvh8zzhcx3ysxv7mdp4-elixir-1.6.4/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/abrm3s7aaichynvh8zzhcx3ysxv7mdp4-elixir-1.6.4...
/nix/store/abrm3s7aaichynvh8zzhcx3ysxv7mdp4-elixir-1.6.4
```
