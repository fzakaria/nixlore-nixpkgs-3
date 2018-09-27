From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR20: 20.3.8 -> 20.3.8.9
Date: Thu, 27 Sep 2018 08:13:54 +0000
Message-ID: <47369.c425000023@nixpkgs.nixlore.dev>
In-Reply-To: <47369@nixpkgs.nixlore.dev>
References: <47369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47369#issuecomment-425000023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47369&attempt_id=284fac02-61b4-406f-a965-a329e349841f)

Attempted: erlangR20

Partial log (click to expand)
```
/nix/store/2z7lhlr9sf5dan5i72yvxp0a7flh0kpz-erlang-20.3.8.9/lib/erlang/lib/inets-6.5.2.4/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2z7lhlr9sf5dan5i72yvxp0a7flh0kpz-erlang-20.3.8.9/lib/erlang/lib/observer-2.7/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2z7lhlr9sf5dan5i72yvxp0a7flh0kpz-erlang-20.3.8.9/lib/erlang/lib/observer-2.7/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2z7lhlr9sf5dan5i72yvxp0a7flh0kpz-erlang-20.3.8.9/lib/erlang/lib/mnesia-4.15.3.2/examples/bench/bench.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2z7lhlr9sf5dan5i72yvxp0a7flh0kpz-erlang-20.3.8.9/lib/erlang/lib/edoc-0.9.2/priv/edoc_generate: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2z7lhlr9sf5dan5i72yvxp0a7flh0kpz-erlang-20.3.8.9...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/2z7lhlr9sf5dan5i72yvxp0a7flh0kpz-erlang-20.3.8.9
```
