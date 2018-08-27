From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_7: 1.7.2 -> 1.7.3
Date: Mon, 27 Aug 2018 13:40:03 +0000
Message-ID: <45673.c416230001@nixpkgs.nixlore.dev>
In-Reply-To: <45673@nixpkgs.nixlore.dev>
References: <45673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45673#issuecomment-416230001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45673&attempt_id=caf907cd-c6be-408a-bfff-2304ca49539f)

Attempted: elixir_1_7

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xn85mvy50s8s0sb9gjjigs8nv45d1570-elixir-1.7.3
gzipping man pages under /nix/store/xn85mvy50s8s0sb9gjjigs8nv45d1570-elixir-1.7.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xn85mvy50s8s0sb9gjjigs8nv45d1570-elixir-1.7.3/lib  /nix/store/xn85mvy50s8s0sb9gjjigs8nv45d1570-elixir-1.7.3/bin
patching script interpreter paths in /nix/store/xn85mvy50s8s0sb9gjjigs8nv45d1570-elixir-1.7.3
/nix/store/xn85mvy50s8s0sb9gjjigs8nv45d1570-elixir-1.7.3/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/xn85mvy50s8s0sb9gjjigs8nv45d1570-elixir-1.7.3/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/xn85mvy50s8s0sb9gjjigs8nv45d1570-elixir-1.7.3/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xn85mvy50s8s0sb9gjjigs8nv45d1570-elixir-1.7.3...
/nix/store/xn85mvy50s8s0sb9gjjigs8nv45d1570-elixir-1.7.3
```
