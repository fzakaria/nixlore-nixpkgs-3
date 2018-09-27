From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlangR21: 21.0 -> 21.1.1
Date: Thu, 27 Sep 2018 09:03:32 +0000
Message-ID: <47371.c425015854@nixpkgs.nixlore.dev>
In-Reply-To: <47371@nixpkgs.nixlore.dev>
References: <47371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47371#issuecomment-425015854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47371&attempt_id=8a7cddd7-7a46-4d0f-a640-5f45d074c6d4)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/2b7qcr8p2vvk1qmj9f6wx8jg18f581rm-erlang-21.1/lib/erlang/misc/makewhatis: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2b7qcr8p2vvk1qmj9f6wx8jg18f581rm-erlang-21.1/lib/erlang/misc/format_man_pages: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2b7qcr8p2vvk1qmj9f6wx8jg18f581rm-erlang-21.1/lib/erlang/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2b7qcr8p2vvk1qmj9f6wx8jg18f581rm-erlang-21.1/lib/erlang/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/2b7qcr8p2vvk1qmj9f6wx8jg18f581rm-erlang-21.1/lib/erlang/bin/start_erl: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2b7qcr8p2vvk1qmj9f6wx8jg18f581rm-erlang-21.1...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/2b7qcr8p2vvk1qmj9f6wx8jg18f581rm-erlang-21.1
```
