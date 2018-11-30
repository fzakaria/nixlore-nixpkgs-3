From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR21: 21.1.2 -> 21.1.3
Date: Fri, 30 Nov 2018 10:18:49 +0000
Message-ID: <50981.c443158073@nixpkgs.nixlore.dev>
In-Reply-To: <50981@nixpkgs.nixlore.dev>
References: <50981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50981#issuecomment-443158073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50981&attempt_id=4bc0bf1d-fe43-413a-8c09-69f0579be86f)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/zy2y5xri64rskx62r7w1sirxys9xk3c6-erlang-21.1.3/lib/erlang/Install: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/zy2y5xri64rskx62r7w1sirxys9xk3c6-erlang-21.1.3/lib/erlang/lib/edoc-0.9.4/priv/edoc_generate: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/zy2y5xri64rskx62r7w1sirxys9xk3c6-erlang-21.1.3/lib/erlang/lib/inets-7.0.2/examples/server_root/cgi-bin/printenv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/zy2y5xri64rskx62r7w1sirxys9xk3c6-erlang-21.1.3/lib/erlang/lib/inets-7.0.2/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/zy2y5xri64rskx62r7w1sirxys9xk3c6-erlang-21.1.3/lib/erlang/lib/mnesia-4.15.5/examples/bench/bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/zy2y5xri64rskx62r7w1sirxys9xk3c6-erlang-21.1.3/lib/erlang/lib/observer-2.8.1/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/zy2y5xri64rskx62r7w1sirxys9xk3c6-erlang-21.1.3/lib/erlang/lib/observer-2.8.1/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/zy2y5xri64rskx62r7w1sirxys9xk3c6-erlang-21.1.3/lib/erlang/misc/format_man_pages: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/zy2y5xri64rskx62r7w1sirxys9xk3c6-erlang-21.1.3/lib/erlang/misc/makewhatis: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/zy2y5xri64rskx62r7w1sirxys9xk3c6-erlang-21.1.3
```
