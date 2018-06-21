From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add erlang-21.0
Date: Thu, 21 Jun 2018 16:47:18 +0000
Message-ID: <42329.c399170074@nixpkgs.nixlore.dev>
In-Reply-To: <42329@nixpkgs.nixlore.dev>
References: <42329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42329#issuecomment-399170074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42329&attempt_id=8bdf2a2d-9b5a-4d1b-b015-98206cb8183f)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/azal4549a183iw91rhd0zl7zh2gp5qc3-erlang-21.0/lib/erlang/lib/inets-7.0/examples/server_root/cgi-bin/printenv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/azal4549a183iw91rhd0zl7zh2gp5qc3-erlang-21.0/lib/erlang/lib/inets-7.0/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/azal4549a183iw91rhd0zl7zh2gp5qc3-erlang-21.0/lib/erlang/lib/edoc-0.9.3/priv/edoc_generate: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/azal4549a183iw91rhd0zl7zh2gp5qc3-erlang-21.0/lib/erlang/lib/observer-2.8/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/azal4549a183iw91rhd0zl7zh2gp5qc3-erlang-21.0/lib/erlang/lib/observer-2.8/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/azal4549a183iw91rhd0zl7zh2gp5qc3-erlang-21.0...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/azal4549a183iw91rhd0zl7zh2gp5qc3-erlang-21.0
```
