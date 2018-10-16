From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlangR21: 21.0 -> 21.1.1
Date: Tue, 16 Oct 2018 07:00:23 +0000
Message-ID: <47371.c430123632@nixpkgs.nixlore.dev>
In-Reply-To: <47371@nixpkgs.nixlore.dev>
References: <47371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47371#issuecomment-430123632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47371&attempt_id=0135f7c1-abe4-4bd2-80f9-a34978850744)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/z821xbfdk95gpqkp6y12mj9m4a1lgrs2-erlang-21.1.1/lib/erlang/Install: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/z821xbfdk95gpqkp6y12mj9m4a1lgrs2-erlang-21.1.1/lib/erlang/lib/edoc-0.9.4/priv/edoc_generate: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/z821xbfdk95gpqkp6y12mj9m4a1lgrs2-erlang-21.1.1/lib/erlang/lib/inets-7.0.2/examples/server_root/cgi-bin/printenv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/z821xbfdk95gpqkp6y12mj9m4a1lgrs2-erlang-21.1.1/lib/erlang/lib/inets-7.0.2/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/z821xbfdk95gpqkp6y12mj9m4a1lgrs2-erlang-21.1.1/lib/erlang/lib/mnesia-4.15.5/examples/bench/bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/z821xbfdk95gpqkp6y12mj9m4a1lgrs2-erlang-21.1.1/lib/erlang/lib/observer-2.8.1/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/z821xbfdk95gpqkp6y12mj9m4a1lgrs2-erlang-21.1.1/lib/erlang/lib/observer-2.8.1/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/z821xbfdk95gpqkp6y12mj9m4a1lgrs2-erlang-21.1.1/lib/erlang/misc/format_man_pages: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/z821xbfdk95gpqkp6y12mj9m4a1lgrs2-erlang-21.1.1/lib/erlang/misc/makewhatis: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/z821xbfdk95gpqkp6y12mj9m4a1lgrs2-erlang-21.1.1
```
