From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR19: 19.3.6.6 -> 19.3.6.11
Date: Thu, 27 Sep 2018 08:41:43 +0000
Message-ID: <47367.c425008690@nixpkgs.nixlore.dev>
In-Reply-To: <47367@nixpkgs.nixlore.dev>
References: <47367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47367#issuecomment-425008690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47367&attempt_id=605a8704-cc3b-4823-aeeb-a8158d2ea9be)

Attempted: erlangR19

Partial log (click to expand)
```
/nix/store/zwzxx75xigig3zx605098l4221hzc0ba-erlang-19.3.6.11/lib/erlang/Install: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/zwzxx75xigig3zx605098l4221hzc0ba-erlang-19.3.6.11/lib/erlang/erts-8.3.5.6/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/zwzxx75xigig3zx605098l4221hzc0ba-erlang-19.3.6.11/lib/erlang/erts-8.3.5.6/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/zwzxx75xigig3zx605098l4221hzc0ba-erlang-19.3.6.11/lib/erlang/erts-8.3.5.6/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/zwzxx75xigig3zx605098l4221hzc0ba-erlang-19.3.6.11/lib/erlang/erts-8.3.5.6/bin/start.src: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/zwzxx75xigig3zx605098l4221hzc0ba-erlang-19.3.6.11/lib/erlang/erts-8.3.5.6/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zwzxx75xigig3zx605098l4221hzc0ba-erlang-19.3.6.11...
wrong ELF type
wrong ELF type
/nix/store/zwzxx75xigig3zx605098l4221hzc0ba-erlang-19.3.6.11
```
