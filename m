From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oprofile: 1.2.0 -> 1.3.0
Date: Wed, 08 Aug 2018 21:14:59 +0000
Message-ID: <44733.c411554767@nixpkgs.nixlore.dev>
In-Reply-To: <44733@nixpkgs.nixlore.dev>
References: <44733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44733#issuecomment-411554767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44733&attempt_id=80d72fe8-9e3b-41e1-a0c3-4606a65222aa)

Attempted: oprofile

Partial log (click to expand)
```
shrinking /nix/store/mv8ggv90bhmq7c0rim42gfgwjvyf4k88-oprofile-1.3.0/bin/opjitconv
shrinking /nix/store/mv8ggv90bhmq7c0rim42gfgwjvyf4k88-oprofile-1.3.0/bin/op-check-perfevents
shrinking /nix/store/mv8ggv90bhmq7c0rim42gfgwjvyf4k88-oprofile-1.3.0/bin/ophelp
shrinking /nix/store/mv8ggv90bhmq7c0rim42gfgwjvyf4k88-oprofile-1.3.0/bin/opimport
gzipping man pages under /nix/store/mv8ggv90bhmq7c0rim42gfgwjvyf4k88-oprofile-1.3.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mv8ggv90bhmq7c0rim42gfgwjvyf4k88-oprofile-1.3.0/lib  /nix/store/mv8ggv90bhmq7c0rim42gfgwjvyf4k88-oprofile-1.3.0/bin
patching script interpreter paths in /nix/store/mv8ggv90bhmq7c0rim42gfgwjvyf4k88-oprofile-1.3.0
checking for references to /build in /nix/store/mv8ggv90bhmq7c0rim42gfgwjvyf4k88-oprofile-1.3.0...
/nix/store/mv8ggv90bhmq7c0rim42gfgwjvyf4k88-oprofile-1.3.0
```
