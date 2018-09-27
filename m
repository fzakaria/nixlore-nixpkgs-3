From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlangR21: 21.0 -> 21.1.1
Date: Thu, 27 Sep 2018 09:11:01 +0000
Message-ID: <47371.c425018202@nixpkgs.nixlore.dev>
In-Reply-To: <47371@nixpkgs.nixlore.dev>
References: <47371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47371#issuecomment-425018202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47371&attempt_id=1c5939a5-43a5-4b6c-b168-f0bc782232d9)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/iksz0kkq8gww4p8ns71arin28jilrg4s-erlang-21.1/lib/erlang/lib/observer-2.8.1/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/iksz0kkq8gww4p8ns71arin28jilrg4s-erlang-21.1/lib/erlang/lib/observer-2.8.1/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/iksz0kkq8gww4p8ns71arin28jilrg4s-erlang-21.1/lib/erlang/lib/inets-7.0.2/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/iksz0kkq8gww4p8ns71arin28jilrg4s-erlang-21.1/lib/erlang/lib/inets-7.0.2/examples/server_root/cgi-bin/printenv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/iksz0kkq8gww4p8ns71arin28jilrg4s-erlang-21.1/lib/erlang/erts-10.1/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/iksz0kkq8gww4p8ns71arin28jilrg4s-erlang-21.1/lib/erlang/erts-10.1/bin/start.src: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/iksz0kkq8gww4p8ns71arin28jilrg4s-erlang-21.1/lib/erlang/erts-10.1/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/iksz0kkq8gww4p8ns71arin28jilrg4s-erlang-21.1/lib/erlang/erts-10.1/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/iksz0kkq8gww4p8ns71arin28jilrg4s-erlang-21.1/lib/erlang/erts-10.1/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/iksz0kkq8gww4p8ns71arin28jilrg4s-erlang-21.1
```
