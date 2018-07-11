From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipster: 1.5.0 -> 2.0.0
Date: Wed, 11 Jul 2018 12:58:28 +0000
Message-ID: <43348.c404159586@nixpkgs.nixlore.dev>
In-Reply-To: <43348@nixpkgs.nixlore.dev>
References: <43348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43348#issuecomment-404159586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43348&attempt_id=622e3612-df0c-4b53-a09f-5c6f5e39a3a9)

Attempted: clipster

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/07gsqj7a28rl6qaiq4lnk2y2nw51058x-clipster-2.0.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/07gsqj7a28rl6qaiq4lnk2y2nw51058x-clipster-2.0.0/bin
patching script interpreter paths in /nix/store/07gsqj7a28rl6qaiq4lnk2y2nw51058x-clipster-2.0.0
/nix/store/07gsqj7a28rl6qaiq4lnk2y2nw51058x-clipster-2.0.0/bin/clipster: interpreter directive changed from "/usr/bin/python3" to "/nix/store/rwh9m81ximm89wfqlbnsv0242kh9msqn-python3-3.6.5-env/bin/python3"
checking for references to /build in /nix/store/07gsqj7a28rl6qaiq4lnk2y2nw51058x-clipster-2.0.0...
Wrapping program /nix/store/07gsqj7a28rl6qaiq4lnk2y2nw51058x-clipster-2.0.0/bin/clipster
/nix/store/07gsqj7a28rl6qaiq4lnk2y2nw51058x-clipster-2.0.0
```
