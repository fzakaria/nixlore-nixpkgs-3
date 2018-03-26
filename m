From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8{22,41}: Fix abi-depends non-determinism.
Date: Mon, 26 Mar 2018 15:14:16 +0000
Message-ID: <37867.c376202107@nixpkgs.nixlore.dev>
In-Reply-To: <37867@nixpkgs.nixlore.dev>
References: <37867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37867#issuecomment-376202107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37867&attempt_id=f92233c0-9e71-42d7-b7eb-a8d645b14ac6)

Attempted: haskell.compiler.ghc822, haskell.compiler.ghc841

Partial log (click to expand)
```
wrong ELF type
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/1v189wf6zyrvhj7wljkha3nn2z4lxwvq-ghc-8.4.1-doc
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1v189wf6zyrvhj7wljkha3nn2z4lxwvq-ghc-8.4.1-doc
/nix/store/1v189wf6zyrvhj7wljkha3nn2z4lxwvq-ghc-8.4.1-doc/share/doc/ghc/html/libraries/gen_contents_index: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/1v189wf6zyrvhj7wljkha3nn2z4lxwvq-ghc-8.4.1-doc...
/nix/store/mz7lirsvz0b0s9wffi5ddcb1l90i11sv-ghc-8.2.2
/nix/store/1clgf3jww0d6dfjpy7blymgqmi4kric0-ghc-8.4.1
```
