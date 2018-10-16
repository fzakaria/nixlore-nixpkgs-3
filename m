From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlangR21: 21.0 -> 21.1.1
Date: Tue, 16 Oct 2018 06:53:39 +0000
Message-ID: <47371.c430122008@nixpkgs.nixlore.dev>
In-Reply-To: <47371@nixpkgs.nixlore.dev>
References: <47371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47371#issuecomment-430122008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47371&attempt_id=1d73ef2f-b19f-431b-b7b1-4317fa2885d6)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/36nqa8lgyab6w2vwcykdi4sqcq8n7nap-erlang-21.1.1/lib/erlang/lib/inets-7.0.2/examples/server_root/cgi-bin/printenv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/36nqa8lgyab6w2vwcykdi4sqcq8n7nap-erlang-21.1.1/lib/erlang/lib/inets-7.0.2/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/36nqa8lgyab6w2vwcykdi4sqcq8n7nap-erlang-21.1.1/lib/erlang/lib/observer-2.8.1/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/36nqa8lgyab6w2vwcykdi4sqcq8n7nap-erlang-21.1.1/lib/erlang/lib/observer-2.8.1/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/36nqa8lgyab6w2vwcykdi4sqcq8n7nap-erlang-21.1.1/lib/erlang/lib/mnesia-4.15.5/examples/bench/bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/36nqa8lgyab6w2vwcykdi4sqcq8n7nap-erlang-21.1.1...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/36nqa8lgyab6w2vwcykdi4sqcq8n7nap-erlang-21.1.1
```
