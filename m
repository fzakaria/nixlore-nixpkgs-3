From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: Enable parallel building
Date: Wed, 22 Aug 2018 22:57:20 +0000
Message-ID: <45484.c415213171@nixpkgs.nixlore.dev>
In-Reply-To: <45484@nixpkgs.nixlore.dev>
References: <45484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45484#issuecomment-415213171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45484&attempt_id=1b3c091e-c692-4b2b-a3b7-c191ad60e54d)

Attempted: erlang

Partial log (click to expand)
```
/nix/store/kakikvmck6qy684nnfi2gva17s91sc44-erlang-19.3.6.6/lib/erlang/Install: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/kakikvmck6qy684nnfi2gva17s91sc44-erlang-19.3.6.6/lib/erlang/erts-8.3.5.4/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/kakikvmck6qy684nnfi2gva17s91sc44-erlang-19.3.6.6/lib/erlang/erts-8.3.5.4/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/kakikvmck6qy684nnfi2gva17s91sc44-erlang-19.3.6.6/lib/erlang/erts-8.3.5.4/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/kakikvmck6qy684nnfi2gva17s91sc44-erlang-19.3.6.6/lib/erlang/erts-8.3.5.4/bin/start.src: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/kakikvmck6qy684nnfi2gva17s91sc44-erlang-19.3.6.6/lib/erlang/erts-8.3.5.4/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kakikvmck6qy684nnfi2gva17s91sc44-erlang-19.3.6.6...
wrong ELF type
wrong ELF type
/nix/store/kakikvmck6qy684nnfi2gva17s91sc44-erlang-19.3.6.6
```
