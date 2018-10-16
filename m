From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlangR21: 21.0 -> 21.1.1
Date: Tue, 16 Oct 2018 15:53:30 +0000
Message-ID: <47371.c430292451@nixpkgs.nixlore.dev>
In-Reply-To: <47371@nixpkgs.nixlore.dev>
References: <47371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47371#issuecomment-430292451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47371&attempt_id=42412f34-58ec-419a-84b9-e4b571bd5fcf)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/5afqh38fng8fs7f85x2j58f14nif8mdc-erlang-21.1.1/lib/erlang/erts-10.1.1/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/5afqh38fng8fs7f85x2j58f14nif8mdc-erlang-21.1.1/lib/erlang/erts-10.1.1/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/5afqh38fng8fs7f85x2j58f14nif8mdc-erlang-21.1.1/lib/erlang/erts-10.1.1/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/5afqh38fng8fs7f85x2j58f14nif8mdc-erlang-21.1.1/lib/erlang/erts-10.1.1/bin/start.src: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/5afqh38fng8fs7f85x2j58f14nif8mdc-erlang-21.1.1/lib/erlang/erts-10.1.1/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5afqh38fng8fs7f85x2j58f14nif8mdc-erlang-21.1.1...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/5afqh38fng8fs7f85x2j58f14nif8mdc-erlang-21.1.1
```
