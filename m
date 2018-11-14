From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.checkseum: init at 0.0.3
Date: Wed, 14 Nov 2018 06:55:37 +0000
Message-ID: <49733.c438557982@nixpkgs.nixlore.dev>
In-Reply-To: <49733@nixpkgs.nixlore.dev>
References: <49733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49733#issuecomment-438557982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49733&attempt_id=36be2958-2840-44c5-8b73-0d058b50cdc0)

Attempted: ocamlPackages.checkseum

Partial log (click to expand)
```
shrinking /nix/store/4h9wqppcqwk5vb8vsxc09ss8ms8ad9b7-ocaml4.06.1-checkseum-0.0.3/lib/ocaml/4.06.1/site-lib/stublibs/dlllaolao_stubs.so
shrinking /nix/store/4h9wqppcqwk5vb8vsxc09ss8ms8ad9b7-ocaml4.06.1-checkseum-0.0.3/lib/ocaml/4.06.1/site-lib/checkseum/ocaml/checkseum_ocaml.cmxs
shrinking /nix/store/4h9wqppcqwk5vb8vsxc09ss8ms8ad9b7-ocaml4.06.1-checkseum-0.0.3/lib/ocaml/4.06.1/site-lib/checkseum/checkseum.cmxs
shrinking /nix/store/4h9wqppcqwk5vb8vsxc09ss8ms8ad9b7-ocaml4.06.1-checkseum-0.0.3/lib/ocaml/4.06.1/site-lib/checkseum/c/checkseum_c.cmxs
shrinking /nix/store/4h9wqppcqwk5vb8vsxc09ss8ms8ad9b7-ocaml4.06.1-checkseum-0.0.3/lib/ocaml/4.06.1/site-lib/checkseum/laolao/laolao.cmxs
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4h9wqppcqwk5vb8vsxc09ss8ms8ad9b7-ocaml4.06.1-checkseum-0.0.3/lib  /nix/store/4h9wqppcqwk5vb8vsxc09ss8ms8ad9b7-ocaml4.06.1-checkseum-0.0.3/bin
patching script interpreter paths in /nix/store/4h9wqppcqwk5vb8vsxc09ss8ms8ad9b7-ocaml4.06.1-checkseum-0.0.3
checking for references to /build in /nix/store/4h9wqppcqwk5vb8vsxc09ss8ms8ad9b7-ocaml4.06.1-checkseum-0.0.3...
/nix/store/4h9wqppcqwk5vb8vsxc09ss8ms8ad9b7-ocaml4.06.1-checkseum-0.0.3
```
