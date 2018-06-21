From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add erlang-21.0
Date: Thu, 21 Jun 2018 16:48:06 +0000
Message-ID: <42329.c399170331@nixpkgs.nixlore.dev>
In-Reply-To: <42329@nixpkgs.nixlore.dev>
References: <42329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42329#issuecomment-399170331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42329&attempt_id=8d612905-435d-45a1-a748-7afdd8af6546)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/qn0xyf5rs8lf3z7pq121mdwqza2mm04y-erlang-21.0/lib/erlang/erts-10.0/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/qn0xyf5rs8lf3z7pq121mdwqza2mm04y-erlang-21.0/lib/erlang/erts-10.0/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/qn0xyf5rs8lf3z7pq121mdwqza2mm04y-erlang-21.0/lib/erlang/erts-10.0/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/qn0xyf5rs8lf3z7pq121mdwqza2mm04y-erlang-21.0/lib/erlang/lib/inets-7.0/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/qn0xyf5rs8lf3z7pq121mdwqza2mm04y-erlang-21.0/lib/erlang/lib/inets-7.0/examples/server_root/cgi-bin/printenv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/qn0xyf5rs8lf3z7pq121mdwqza2mm04y-erlang-21.0/lib/erlang/lib/observer-2.8/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/qn0xyf5rs8lf3z7pq121mdwqza2mm04y-erlang-21.0/lib/erlang/lib/observer-2.8/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/qn0xyf5rs8lf3z7pq121mdwqza2mm04y-erlang-21.0/lib/erlang/lib/edoc-0.9.3/priv/edoc_generate: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/qn0xyf5rs8lf3z7pq121mdwqza2mm04y-erlang-21.0/lib/erlang/lib/mnesia-4.15.4/examples/bench/bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/qn0xyf5rs8lf3z7pq121mdwqza2mm04y-erlang-21.0
```
