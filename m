From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: Enable parallel building
Date: Wed, 22 Aug 2018 22:35:12 +0000
Message-ID: <45484.c415204879@nixpkgs.nixlore.dev>
In-Reply-To: <45484@nixpkgs.nixlore.dev>
References: <45484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45484#issuecomment-415204879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45484&attempt_id=f257b3bf-ae4c-45f8-acde-0a842db433ca)

Attempted: erlang

Partial log (click to expand)
```
/nix/store/1sbirrixr9srxi77lclykhcjy4yj2j2w-erlang-19.3.6.6/lib/erlang/bin/start_erl: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/1sbirrixr9srxi77lclykhcjy4yj2j2w-erlang-19.3.6.6/lib/erlang/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/1sbirrixr9srxi77lclykhcjy4yj2j2w-erlang-19.3.6.6/lib/erlang/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/1sbirrixr9srxi77lclykhcjy4yj2j2w-erlang-19.3.6.6/lib/erlang/misc/makewhatis: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/1sbirrixr9srxi77lclykhcjy4yj2j2w-erlang-19.3.6.6/lib/erlang/misc/format_man_pages: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/1sbirrixr9srxi77lclykhcjy4yj2j2w-erlang-19.3.6.6/lib/erlang/Install: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1sbirrixr9srxi77lclykhcjy4yj2j2w-erlang-19.3.6.6...
wrong ELF type
wrong ELF type
/nix/store/1sbirrixr9srxi77lclykhcjy4yj2j2w-erlang-19.3.6.6
```
