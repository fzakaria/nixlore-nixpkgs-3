From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Mon, 24 Sep 2018 16:28:54 +0000
Message-ID: <34265.c424038145@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#issuecomment-424038145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34265&attempt_id=ced7c07a-b60e-4ae9-accb-ee64bd089d8a)

Attempted: rabbitmq-server

Partial log (click to expand)
```
/nix/store/hhhz83blfp8l2n45y8a5sipzvazj017a-erlang-20.3.8/lib/erlang/erts-9.3.3/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/hhhz83blfp8l2n45y8a5sipzvazj017a-erlang-20.3.8/lib/erlang/erts-9.3.3/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/hhhz83blfp8l2n45y8a5sipzvazj017a-erlang-20.3.8/lib/erlang/erts-9.3.3/bin/start.src: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/hhhz83blfp8l2n45y8a5sipzvazj017a-erlang-20.3.8/lib/erlang/erts-9.3.3/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hhhz83blfp8l2n45y8a5sipzvazj017a-erlang-20.3.8...
wrong ELF type
wrong ELF type
wrong ELF type
cannot build derivation '/nix/store/1kgsv2m4k4zkfsbpab20kbjvaly7bjca-rabbitmq-server-3.7.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1kgsv2m4k4zkfsbpab20kbjvaly7bjca-rabbitmq-server-3.7.8.drv' failed
```
