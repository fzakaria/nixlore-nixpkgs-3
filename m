From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR21: 21.1.1 -> 21.1.2
Date: Sat, 17 Nov 2018 12:49:50 +0000
Message-ID: <50470.c439614297@nixpkgs.nixlore.dev>
In-Reply-To: <50470@nixpkgs.nixlore.dev>
References: <50470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50470#issuecomment-439614297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50470&attempt_id=1d96aad0-58ca-4e20-9cab-2c31f47f63a1)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/6b52hqh124yxpkcpw6qwld7a38sab6ck-erlang-21.1.2/lib/erlang/erts-10.1.2/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/6b52hqh124yxpkcpw6qwld7a38sab6ck-erlang-21.1.2/lib/erlang/erts-10.1.2/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/6b52hqh124yxpkcpw6qwld7a38sab6ck-erlang-21.1.2/lib/erlang/erts-10.1.2/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/6b52hqh124yxpkcpw6qwld7a38sab6ck-erlang-21.1.2/lib/erlang/erts-10.1.2/bin/start.src: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/6b52hqh124yxpkcpw6qwld7a38sab6ck-erlang-21.1.2/lib/erlang/erts-10.1.2/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6b52hqh124yxpkcpw6qwld7a38sab6ck-erlang-21.1.2...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/6b52hqh124yxpkcpw6qwld7a38sab6ck-erlang-21.1.2
```
