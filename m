From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR20: 20.3.8 -> 20.3.8.9
Date: Thu, 27 Sep 2018 08:19:16 +0000
Message-ID: <47369.c425001537@nixpkgs.nixlore.dev>
In-Reply-To: <47369@nixpkgs.nixlore.dev>
References: <47369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47369#issuecomment-425001537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47369&attempt_id=93f42f29-f82e-40c0-83ed-d2368c2e747f)

Attempted: erlangR20

Partial log (click to expand)
```
/nix/store/k4sidcd31qgvjmzy0869qyvmqnb6y0x3-erlang-20.3.8.9/lib/erlang/Install: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/k4sidcd31qgvjmzy0869qyvmqnb6y0x3-erlang-20.3.8.9/lib/erlang/lib/edoc-0.9.2/priv/edoc_generate: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/k4sidcd31qgvjmzy0869qyvmqnb6y0x3-erlang-20.3.8.9/lib/erlang/lib/inets-6.5.2.4/examples/server_root/cgi-bin/printenv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/k4sidcd31qgvjmzy0869qyvmqnb6y0x3-erlang-20.3.8.9/lib/erlang/lib/inets-6.5.2.4/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/k4sidcd31qgvjmzy0869qyvmqnb6y0x3-erlang-20.3.8.9/lib/erlang/lib/mnesia-4.15.3.2/examples/bench/bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/k4sidcd31qgvjmzy0869qyvmqnb6y0x3-erlang-20.3.8.9/lib/erlang/lib/observer-2.7/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/k4sidcd31qgvjmzy0869qyvmqnb6y0x3-erlang-20.3.8.9/lib/erlang/lib/observer-2.7/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/k4sidcd31qgvjmzy0869qyvmqnb6y0x3-erlang-20.3.8.9/lib/erlang/misc/format_man_pages: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/k4sidcd31qgvjmzy0869qyvmqnb6y0x3-erlang-20.3.8.9/lib/erlang/misc/makewhatis: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/k4sidcd31qgvjmzy0869qyvmqnb6y0x3-erlang-20.3.8.9
```
