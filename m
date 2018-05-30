From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.6.0 -> 4.7.1
Date: Wed, 30 May 2018 22:23:06 +0000
Message-ID: <41068.c393339005@nixpkgs.nixlore.dev>
In-Reply-To: <41068@nixpkgs.nixlore.dev>
References: <41068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41068#issuecomment-393339005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41068&attempt_id=88ea9292-282a-4b76-ae12-d5bd05e4205b)

Attempted: z3

Partial log (click to expand)
```
Z3Py was installed at /nix/store/79ndy4dbp3b2wvb7whi56nk9r86m35m8-z3-4.7.1/lib/python2.7/site-packages, make sure this directory is in your PYTHONPATH environment variable. @echo Z3 was successfully installed.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/79ndy4dbp3b2wvb7whi56nk9r86m35m8-z3-4.7.1
shrinking /nix/store/79ndy4dbp3b2wvb7whi56nk9r86m35m8-z3-4.7.1/bin/z3
shrinking /nix/store/79ndy4dbp3b2wvb7whi56nk9r86m35m8-z3-4.7.1/lib/libz3.so
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/79ndy4dbp3b2wvb7whi56nk9r86m35m8-z3-4.7.1/lib  /nix/store/79ndy4dbp3b2wvb7whi56nk9r86m35m8-z3-4.7.1/bin
patching script interpreter paths in /nix/store/79ndy4dbp3b2wvb7whi56nk9r86m35m8-z3-4.7.1
checking for references to /build in /nix/store/79ndy4dbp3b2wvb7whi56nk9r86m35m8-z3-4.7.1...
/nix/store/79ndy4dbp3b2wvb7whi56nk9r86m35m8-z3-4.7.1
```
