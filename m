From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcdio-paranoia: fix darwin build
Date: Sat, 24 Mar 2018 19:20:05 +0000
Message-ID: <37735.c375917989@nixpkgs.nixlore.dev>
In-Reply-To: <37735@nixpkgs.nixlore.dev>
References: <37735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37735#issuecomment-375917989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37735&attempt_id=1c2a43c9-b3ce-4ac4-8d0e-eaf543c112f1)

Attempted: cmus

Partial log (click to expand)
```
INSTALL /nix/store/r3vajz2lg0a9rv5sn3afiw809b64jas6-cmus-2.7.1/share/man/man1/cmus-remote.1
INSTALL /nix/store/r3vajz2lg0a9rv5sn3afiw809b64jas6-cmus-2.7.1/share/man/man7/cmus-tutorial.7
INSTALL /nix/store/r3vajz2lg0a9rv5sn3afiw809b64jas6-cmus-2.7.1/share/doc/cmus/examples/cmus-status-display
post-installation fixup
gzipping man pages under /nix/store/r3vajz2lg0a9rv5sn3afiw809b64jas6-cmus-2.7.1/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3vajz2lg0a9rv5sn3afiw809b64jas6-cmus-2.7.1/lib  /nix/store/r3vajz2lg0a9rv5sn3afiw809b64jas6-cmus-2.7.1/bin
patching script interpreter paths in /nix/store/r3vajz2lg0a9rv5sn3afiw809b64jas6-cmus-2.7.1
/nix/store/r3vajz2lg0a9rv5sn3afiw809b64jas6-cmus-2.7.1/share/doc/cmus/examples/cmus-status-display: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/r3vajz2lg0a9rv5sn3afiw809b64jas6-cmus-2.7.1
```
