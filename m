From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR19: 19.3.6.6 -> 19.3.6.11
Date: Thu, 27 Sep 2018 08:19:57 +0000
Message-ID: <47367.c425001750@nixpkgs.nixlore.dev>
In-Reply-To: <47367@nixpkgs.nixlore.dev>
References: <47367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47367#issuecomment-425001750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47367&attempt_id=cc2b69cd-f862-413e-9174-e7520ef10dfe)

Attempted: erlangR19

Partial log (click to expand)
```
/nix/store/alvs1slhf8g54ckyz51nq0zyf8j2bn4g-erlang-19.3.6.11/lib/erlang/erts-8.3.5.6/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/alvs1slhf8g54ckyz51nq0zyf8j2bn4g-erlang-19.3.6.11/lib/erlang/erts-8.3.5.6/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/alvs1slhf8g54ckyz51nq0zyf8j2bn4g-erlang-19.3.6.11/lib/erlang/erts-8.3.5.6/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/alvs1slhf8g54ckyz51nq0zyf8j2bn4g-erlang-19.3.6.11/lib/erlang/lib/inets-6.3.9/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/alvs1slhf8g54ckyz51nq0zyf8j2bn4g-erlang-19.3.6.11/lib/erlang/lib/inets-6.3.9/examples/server_root/cgi-bin/printenv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/alvs1slhf8g54ckyz51nq0zyf8j2bn4g-erlang-19.3.6.11/lib/erlang/lib/mnesia-4.14.3.1/examples/bench/bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/alvs1slhf8g54ckyz51nq0zyf8j2bn4g-erlang-19.3.6.11/lib/erlang/lib/observer-2.3.1/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/alvs1slhf8g54ckyz51nq0zyf8j2bn4g-erlang-19.3.6.11/lib/erlang/lib/observer-2.3.1/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/alvs1slhf8g54ckyz51nq0zyf8j2bn4g-erlang-19.3.6.11/lib/erlang/lib/edoc-0.8.1/priv/edoc_generate: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/alvs1slhf8g54ckyz51nq0zyf8j2bn4g-erlang-19.3.6.11
```
