From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.25 -> 2.25.1
Date: Fri, 16 Mar 2018 18:06:28 +0000
Message-ID: <37183.c373798195@nixpkgs.nixlore.dev>
In-Reply-To: <37183@nixpkgs.nixlore.dev>
References: <37183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37183#issuecomment-373798195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37183&attempt_id=d7a299a7-1b5a-4dcd-a4e0-69f3a67f1cac)

Attempted: feh

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/cw4fcsrr4j4gnk3vz0lvvwrp3qzzdqkh-feh-2.25.1/share': Directory not empty
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cw4fcsrr4j4gnk3vz0lvvwrp3qzzdqkh-feh-2.25.1/bin
patching script interpreter paths in /nix/store/cw4fcsrr4j4gnk3vz0lvvwrp3qzzdqkh-feh-2.25.1
gzipping man pages under /nix/store/l5kfj14jz6q2x19ygrp5yi9db107jcmw-feh-2.25.1-man/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/l5kfj14jz6q2x19ygrp5yi9db107jcmw-feh-2.25.1-man
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/45lmpfv70yylnz6g8xnxva9dl2hxfv34-feh-2.25.1-doc
/nix/store/cw4fcsrr4j4gnk3vz0lvvwrp3qzzdqkh-feh-2.25.1
```
