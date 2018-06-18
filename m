From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR20: 20.3.2 -> 20.3.8
Date: Mon, 18 Jun 2018 20:20:53 +0000
Message-ID: <42170.c398182684@nixpkgs.nixlore.dev>
In-Reply-To: <42170@nixpkgs.nixlore.dev>
References: <42170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42170#issuecomment-398182684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42170&attempt_id=f520d38b-4b88-4ea9-a941-b9cbc8bd3f1f)

Attempted: erlangR20

Partial log (click to expand)
```
/nix/store/rzxigqhk9d2hcdzwsfq9w03dxf9pldj9-erlang-20.3.8/lib/erlang/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/rzxigqhk9d2hcdzwsfq9w03dxf9pldj9-erlang-20.3.8/lib/erlang/bin/start_erl: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/rzxigqhk9d2hcdzwsfq9w03dxf9pldj9-erlang-20.3.8/lib/erlang/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/rzxigqhk9d2hcdzwsfq9w03dxf9pldj9-erlang-20.3.8/lib/erlang/lib/inets-6.5.2/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/rzxigqhk9d2hcdzwsfq9w03dxf9pldj9-erlang-20.3.8/lib/erlang/lib/inets-6.5.2/examples/server_root/cgi-bin/printenv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/rzxigqhk9d2hcdzwsfq9w03dxf9pldj9-erlang-20.3.8/lib/erlang/lib/observer-2.7/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/rzxigqhk9d2hcdzwsfq9w03dxf9pldj9-erlang-20.3.8/lib/erlang/lib/observer-2.7/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/rzxigqhk9d2hcdzwsfq9w03dxf9pldj9-erlang-20.3.8/lib/erlang/lib/mnesia-4.15.3/examples/bench/bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/rzxigqhk9d2hcdzwsfq9w03dxf9pldj9-erlang-20.3.8/lib/erlang/lib/edoc-0.9.2/priv/edoc_generate: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/rzxigqhk9d2hcdzwsfq9w03dxf9pldj9-erlang-20.3.8
```
