From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR21: 21.1.1 -> 21.1.2
Date: Sat, 17 Nov 2018 14:12:40 +0000
Message-ID: <50470.c439619993@nixpkgs.nixlore.dev>
In-Reply-To: <50470@nixpkgs.nixlore.dev>
References: <50470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50470#issuecomment-439619993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50470&attempt_id=428dc18b-c25f-4b5a-a347-50825fa15b68)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2/lib/erlang/lib/inets-7.0.2/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2/lib/erlang/lib/observer-2.8.1/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2/lib/erlang/lib/observer-2.8.1/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2/lib/erlang/lib/mnesia-4.15.5/examples/bench/bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2...
wrong ELF type
wrong ELF type
wrong ELF type
cannot link '/nix/store/.links/15g0cqb5c41rwnlijv044phicyjlqxbsj3qcpis03ad72ag8s7p4' to '/nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2/lib/erlang/lib/wx-1.8.5/doc/html/wxPen.html': No space left on device
/nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2
```
