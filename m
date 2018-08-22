From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: Enable parallel building
Date: Wed, 22 Aug 2018 22:35:38 +0000
Message-ID: <45484.c415204982@nixpkgs.nixlore.dev>
In-Reply-To: <45484@nixpkgs.nixlore.dev>
References: <45484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45484#issuecomment-415204982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45484&attempt_id=bff2894e-6d46-41c3-b073-312e7350e6cf)

Attempted: erlang

Partial log (click to expand)
```
/nix/store/py3bqpxp01ndhz29xpdb06gsbqbn7ars-erlang-19.3.6.6/lib/erlang/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/py3bqpxp01ndhz29xpdb06gsbqbn7ars-erlang-19.3.6.6/lib/erlang/bin/start_erl: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/py3bqpxp01ndhz29xpdb06gsbqbn7ars-erlang-19.3.6.6/lib/erlang/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/py3bqpxp01ndhz29xpdb06gsbqbn7ars-erlang-19.3.6.6/lib/erlang/lib/inets-6.3.9/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/py3bqpxp01ndhz29xpdb06gsbqbn7ars-erlang-19.3.6.6/lib/erlang/lib/inets-6.3.9/examples/server_root/cgi-bin/printenv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/py3bqpxp01ndhz29xpdb06gsbqbn7ars-erlang-19.3.6.6/lib/erlang/lib/mnesia-4.14.3.1/examples/bench/bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/py3bqpxp01ndhz29xpdb06gsbqbn7ars-erlang-19.3.6.6/lib/erlang/lib/observer-2.3.1/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/py3bqpxp01ndhz29xpdb06gsbqbn7ars-erlang-19.3.6.6/lib/erlang/lib/observer-2.3.1/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/py3bqpxp01ndhz29xpdb06gsbqbn7ars-erlang-19.3.6.6/lib/erlang/lib/edoc-0.8.1/priv/edoc_generate: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/py3bqpxp01ndhz29xpdb06gsbqbn7ars-erlang-19.3.6.6
```
