From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR21: 21.1.1 -> 21.1.2
Date: Sat, 17 Nov 2018 12:47:54 +0000
Message-ID: <50470.c439614180@nixpkgs.nixlore.dev>
In-Reply-To: <50470@nixpkgs.nixlore.dev>
References: <50470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50470#issuecomment-439614180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50470&attempt_id=eab4c52e-1a70-4d60-8819-fe4feca40498)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2/lib/erlang/erts-10.1.2/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2/lib/erlang/erts-10.1.2/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2/lib/erlang/misc/makewhatis: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2/lib/erlang/misc/format_man_pages: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2/lib/erlang/Install: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/9d04gailf8isdgymmvrbncw4ykqvgq7d-erlang-21.1.2
```
