From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: add dmenu dependency
Date: Thu, 22 Mar 2018 09:44:17 +0000
Message-ID: <37492.c375236469@nixpkgs.nixlore.dev>
In-Reply-To: <37492@nixpkgs.nixlore.dev>
References: <37492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37492#issuecomment-375236469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37492&attempt_id=87cf5e8c-fe78-40ff-946c-9511e1b43c21)

Attempted: st

Partial log (click to expand)
```
Please see the README file regarding the terminfo entry of st.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rh18j7l0w9vj4cg2qnzqfhqhhnnp0b6r-st-0.8.1
shrinking /nix/store/rh18j7l0w9vj4cg2qnzqfhqhhnnp0b6r-st-0.8.1/bin/.st-wrapped
gzipping man pages under /nix/store/rh18j7l0w9vj4cg2qnzqfhqhhnnp0b6r-st-0.8.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rh18j7l0w9vj4cg2qnzqfhqhhnnp0b6r-st-0.8.1/bin
patching script interpreter paths in /nix/store/rh18j7l0w9vj4cg2qnzqfhqhhnnp0b6r-st-0.8.1
checking for references to /build in /nix/store/rh18j7l0w9vj4cg2qnzqfhqhhnnp0b6r-st-0.8.1...
/nix/store/rh18j7l0w9vj4cg2qnzqfhqhhnnp0b6r-st-0.8.1
```
