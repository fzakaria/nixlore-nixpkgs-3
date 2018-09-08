From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-5 -> 2.9.5-6
Date: Sat, 08 Sep 2018 21:27:38 +0000
Message-ID: <46395.c419673985@nixpkgs.nixlore.dev>
In-Reply-To: <46395@nixpkgs.nixlore.dev>
References: <46395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46395#issuecomment-419673985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46395&attempt_id=d1e2719d-54c1-4f1b-b566-c79cf5e3075f)

Attempted: testssl

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jlw5h8m8qgnb6amgvl5yhnyrmkhf6gd9-testssl.sh-2.9.5-6
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jlw5h8m8qgnb6amgvl5yhnyrmkhf6gd9-testssl.sh-2.9.5-6/bin
patching script interpreter paths in /nix/store/jlw5h8m8qgnb6amgvl5yhnyrmkhf6gd9-testssl.sh-2.9.5-6
/nix/store/jlw5h8m8qgnb6amgvl5yhnyrmkhf6gd9-testssl.sh-2.9.5-6/bin/.testssl.sh-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/jlw5h8m8qgnb6amgvl5yhnyrmkhf6gd9-testssl.sh-2.9.5-6...
/nix/store/jlw5h8m8qgnb6amgvl5yhnyrmkhf6gd9-testssl.sh-2.9.5-6
```
