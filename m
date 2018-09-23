From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR18: apply upstream patches to fix nondeterministic build failures
Date: Sun, 23 Sep 2018 08:41:53 +0000
Message-ID: <47202.c423801018@nixpkgs.nixlore.dev>
In-Reply-To: <47202@nixpkgs.nixlore.dev>
References: <47202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47202#issuecomment-423801018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47202&attempt_id=d59e9cda-a687-456c-a968-129473f73c30)

Attempted: erlangR18

Partial log (click to expand)
```
/nix/store/cs1wrlrmyfifgzj7flggnm6m0r25c4cl-erlang-18.3.4.8/lib/erlang/erts-7.3.1.4/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/cs1wrlrmyfifgzj7flggnm6m0r25c4cl-erlang-18.3.4.8/lib/erlang/erts-7.3.1.4/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/cs1wrlrmyfifgzj7flggnm6m0r25c4cl-erlang-18.3.4.8/lib/erlang/erts-7.3.1.4/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/cs1wrlrmyfifgzj7flggnm6m0r25c4cl-erlang-18.3.4.8/lib/erlang/erts-7.3.1.4/bin/start.src: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/cs1wrlrmyfifgzj7flggnm6m0r25c4cl-erlang-18.3.4.8/lib/erlang/erts-7.3.1.4/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cs1wrlrmyfifgzj7flggnm6m0r25c4cl-erlang-18.3.4.8...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/cs1wrlrmyfifgzj7flggnm6m0r25c4cl-erlang-18.3.4.8
```
