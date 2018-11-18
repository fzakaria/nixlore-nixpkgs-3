From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: remove aarch64 from platforms
Date: Sun, 18 Nov 2018 12:18:59 +0000
Message-ID: <50579.c439688638@nixpkgs.nixlore.dev>
In-Reply-To: <50579@nixpkgs.nixlore.dev>
References: <50579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50579#issuecomment-439688638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50579&attempt_id=d57f93ae-9e8d-48d0-9559-5c5dd52b30ee)

Attempted: erlang

Partial log (click to expand)
```
/nix/store/46yv8qi00lig4rj9z51hhfjxfs1l369w-erlang-20.3.8.9/lib/erlang/erts-9.3.3.3/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/46yv8qi00lig4rj9z51hhfjxfs1l369w-erlang-20.3.8.9/lib/erlang/erts-9.3.3.3/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/46yv8qi00lig4rj9z51hhfjxfs1l369w-erlang-20.3.8.9/lib/erlang/erts-9.3.3.3/bin/start_erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/46yv8qi00lig4rj9z51hhfjxfs1l369w-erlang-20.3.8.9/lib/erlang/erts-9.3.3.3/bin/start.src: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/46yv8qi00lig4rj9z51hhfjxfs1l369w-erlang-20.3.8.9/lib/erlang/erts-9.3.3.3/bin/erl.src: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/46yv8qi00lig4rj9z51hhfjxfs1l369w-erlang-20.3.8.9...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/46yv8qi00lig4rj9z51hhfjxfs1l369w-erlang-20.3.8.9
```
