From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR18: apply upstream patches to fix nondeterministic build failures
Date: Sun, 23 Sep 2018 08:55:32 +0000
Message-ID: <47202.c423801657@nixpkgs.nixlore.dev>
In-Reply-To: <47202@nixpkgs.nixlore.dev>
References: <47202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47202#issuecomment-423801657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47202&attempt_id=44e7a808-b591-4be2-aa44-5e0b0ffe069b)

Attempted: erlangR18

Partial log (click to expand)
```
/nix/store/2z503v8mq99x2l3i1zff41cmfs2bv5aw-erlang-18.3.4.8/lib/erlang/erts-7.3.1.4/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2z503v8mq99x2l3i1zff41cmfs2bv5aw-erlang-18.3.4.8/lib/erlang/erts-7.3.1.4/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2z503v8mq99x2l3i1zff41cmfs2bv5aw-erlang-18.3.4.8/lib/erlang/bin/start_erl: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2z503v8mq99x2l3i1zff41cmfs2bv5aw-erlang-18.3.4.8/lib/erlang/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2z503v8mq99x2l3i1zff41cmfs2bv5aw-erlang-18.3.4.8/lib/erlang/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2z503v8mq99x2l3i1zff41cmfs2bv5aw-erlang-18.3.4.8...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/2z503v8mq99x2l3i1zff41cmfs2bv5aw-erlang-18.3.4.8
```
