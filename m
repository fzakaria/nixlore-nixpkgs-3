From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todo-txt-cli: 2.10 -> 2.11.0
Date: Mon, 23 Apr 2018 15:05:19 +0000
Message-ID: <39371.c383608623@nixpkgs.nixlore.dev>
In-Reply-To: <39371@nixpkgs.nixlore.dev>
References: <39371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39371#issuecomment-383608623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39371&attempt_id=16b28669-58d2-49d3-b1fc-8874ee79fa8a)

Attempted: todo-txt-cli

Partial log (click to expand)
```
install: creating directory '/nix/store/2r65i8s4rw20gsbpc5fr69lkh4v3lmaj-todo.txt-cli-2.11.0/etc/todo'
'todo.cfg' -> '/nix/store/2r65i8s4rw20gsbpc5fr69lkh4v3lmaj-todo.txt-cli-2.11.0/etc/todo/config'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2r65i8s4rw20gsbpc5fr69lkh4v3lmaj-todo.txt-cli-2.11.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2r65i8s4rw20gsbpc5fr69lkh4v3lmaj-todo.txt-cli-2.11.0/bin
patching script interpreter paths in /nix/store/2r65i8s4rw20gsbpc5fr69lkh4v3lmaj-todo.txt-cli-2.11.0
/nix/store/2r65i8s4rw20gsbpc5fr69lkh4v3lmaj-todo.txt-cli-2.11.0/bin/todo.sh: interpreter directive changed from " /bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/2r65i8s4rw20gsbpc5fr69lkh4v3lmaj-todo.txt-cli-2.11.0...
/nix/store/2r65i8s4rw20gsbpc5fr69lkh4v3lmaj-todo.txt-cli-2.11.0
```
