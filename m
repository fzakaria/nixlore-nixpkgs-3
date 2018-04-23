From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todo-txt-cli: 2.10 -> 2.11.0
Date: Mon, 23 Apr 2018 15:05:23 +0000
Message-ID: <39371.c383608636@nixpkgs.nixlore.dev>
In-Reply-To: <39371@nixpkgs.nixlore.dev>
References: <39371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39371#issuecomment-383608636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39371&attempt_id=a5cea47d-e94e-4638-a5fa-310bb9f2b4df)

Attempted: todo-txt-cli

Partial log (click to expand)
```
install: creating directory '/nix/store/z2h836mrg6ixqpxfnwk9r96xrji05lag-todo.txt-cli-2.11.0/etc/bash_completion.d'
'todo_completion' -> '/nix/store/z2h836mrg6ixqpxfnwk9r96xrji05lag-todo.txt-cli-2.11.0/etc/bash_completion.d/todo'
install: creating directory '/nix/store/z2h836mrg6ixqpxfnwk9r96xrji05lag-todo.txt-cli-2.11.0/etc/todo'
'todo.cfg' -> '/nix/store/z2h836mrg6ixqpxfnwk9r96xrji05lag-todo.txt-cli-2.11.0/etc/todo/config'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z2h836mrg6ixqpxfnwk9r96xrji05lag-todo.txt-cli-2.11.0/bin
patching script interpreter paths in /nix/store/z2h836mrg6ixqpxfnwk9r96xrji05lag-todo.txt-cli-2.11.0
/nix/store/z2h836mrg6ixqpxfnwk9r96xrji05lag-todo.txt-cli-2.11.0/bin/todo.sh: interpreter directive changed from " /bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/z2h836mrg6ixqpxfnwk9r96xrji05lag-todo.txt-cli-2.11.0
```
