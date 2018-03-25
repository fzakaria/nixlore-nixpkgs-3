From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang R18-20: updates
Date: Sun, 25 Mar 2018 11:31:12 +0000
Message-ID: <37580.c375963424@nixpkgs.nixlore.dev>
In-Reply-To: <37580@nixpkgs.nixlore.dev>
References: <37580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37580#issuecomment-375963424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37580&attempt_id=91d37ae4-404b-4d3b-9549-26a5bcd56fe9)

Attempted: erlangR18, erlangR19, erlangR20

Partial log (click to expand)
```
/nix/store/xc7yfq5jccjnds0pd9wgsqcl9a1s67b9-erlang-19.3.6.6/lib/erlang/erts-8.3.5.4/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/xc7yfq5jccjnds0pd9wgsqcl9a1s67b9-erlang-19.3.6.6/lib/erlang/erts-8.3.5.4/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/xc7yfq5jccjnds0pd9wgsqcl9a1s67b9-erlang-19.3.6.6/lib/erlang/erts-8.3.5.4/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/xc7yfq5jccjnds0pd9wgsqcl9a1s67b9-erlang-19.3.6.6/lib/erlang/erts-8.3.5.4/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-erlang-19.3.6.6.drv-0 in /nix/store/xc7yfq5jccjnds0pd9wgsqcl9a1s67b9-erlang-19.3.6.6...
wrong ELF type
wrong ELF type
/nix/store/nxnssy7d8icfamjjjh0cjd6r8wjcv9i1-erlang-18.3.4.8
/nix/store/xc7yfq5jccjnds0pd9wgsqcl9a1s67b9-erlang-19.3.6.6
/nix/store/4im7fqm57f4p2wj8y92b6byw73n8wsqd-erlang-20.3.1
```
