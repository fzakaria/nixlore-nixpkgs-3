From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.7.3 -> 1.7.4
Date: Thu, 25 Oct 2018 14:00:30 +0000
Message-ID: <49103.c433062619@nixpkgs.nixlore.dev>
In-Reply-To: <49103@nixpkgs.nixlore.dev>
References: <49103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49103#issuecomment-433062619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49103&attempt_id=754b8c03-19a4-4b79-940b-c210e071ea44)

Attempted: elixir

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2jwynzilc4jrxjq24xb0niq8937k9zd4-elixir-1.7.4
gzipping man pages under /nix/store/2jwynzilc4jrxjq24xb0niq8937k9zd4-elixir-1.7.4/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jwynzilc4jrxjq24xb0niq8937k9zd4-elixir-1.7.4/lib  /nix/store/2jwynzilc4jrxjq24xb0niq8937k9zd4-elixir-1.7.4/bin
patching script interpreter paths in /nix/store/2jwynzilc4jrxjq24xb0niq8937k9zd4-elixir-1.7.4
/nix/store/2jwynzilc4jrxjq24xb0niq8937k9zd4-elixir-1.7.4/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/2jwynzilc4jrxjq24xb0niq8937k9zd4-elixir-1.7.4/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/2jwynzilc4jrxjq24xb0niq8937k9zd4-elixir-1.7.4/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2jwynzilc4jrxjq24xb0niq8937k9zd4-elixir-1.7.4...
/nix/store/2jwynzilc4jrxjq24xb0niq8937k9zd4-elixir-1.7.4
```
