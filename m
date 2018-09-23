From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR18: apply upstream patches to fix nondeterministic build failures
Date: Sun, 23 Sep 2018 08:29:21 +0000
Message-ID: <47202.c423800438@nixpkgs.nixlore.dev>
In-Reply-To: <47202@nixpkgs.nixlore.dev>
References: <47202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47202#issuecomment-423800438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47202&attempt_id=894af19e-2891-4e6f-80e8-087bb8535935)

Attempted: erlangR18

Partial log (click to expand)
```
/nix/store/8ylms00abpc3r0i35azwz0ad92bdd30r-erlang-18.3.4.8/lib/erlang/erts-7.3.1.4/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/8ylms00abpc3r0i35azwz0ad92bdd30r-erlang-18.3.4.8/lib/erlang/erts-7.3.1.4/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/8ylms00abpc3r0i35azwz0ad92bdd30r-erlang-18.3.4.8/lib/erlang/lib/mnesia-4.13.4/examples/bench/bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/8ylms00abpc3r0i35azwz0ad92bdd30r-erlang-18.3.4.8/lib/erlang/lib/inets-6.2.4.1/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/8ylms00abpc3r0i35azwz0ad92bdd30r-erlang-18.3.4.8/lib/erlang/lib/inets-6.2.4.1/examples/server_root/cgi-bin/printenv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/8ylms00abpc3r0i35azwz0ad92bdd30r-erlang-18.3.4.8/lib/erlang/lib/edoc-0.7.18/priv/edoc_generate: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/8ylms00abpc3r0i35azwz0ad92bdd30r-erlang-18.3.4.8/lib/erlang/lib/observer-2.1.2/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/8ylms00abpc3r0i35azwz0ad92bdd30r-erlang-18.3.4.8/lib/erlang/lib/observer-2.1.2/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/8ylms00abpc3r0i35azwz0ad92bdd30r-erlang-18.3.4.8/lib/erlang/lib/webtool-0.9.1/priv/bin/start_webtool: interpreter directive changed from "/bin/sh " to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/8ylms00abpc3r0i35azwz0ad92bdd30r-erlang-18.3.4.8
```
