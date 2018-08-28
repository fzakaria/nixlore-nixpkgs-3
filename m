From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: split a coreutils-full version
Date: Tue, 28 Aug 2018 22:37:37 +0000
Message-ID: <45720.c416763227@nixpkgs.nixlore.dev>
In-Reply-To: <45720@nixpkgs.nixlore.dev>
References: <45720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45720#issuecomment-416763227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45720&attempt_id=484e0b4e-f5d9-4623-a35a-330fa5592b71)

Attempted: coreutils

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-coreutils-8.29.drv-0/coreutils-8.29/gnulib-tests'
make[2]: Leaving directory '/private/tmp/nix-build-coreutils-8.29.drv-0/coreutils-8.29/gnulib-tests'
make[1]: Leaving directory '/private/tmp/nix-build-coreutils-8.29.drv-0/coreutils-8.29'
post-installation fixup
strip is /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/r5g3kfqkf2hsbp00l6mjldrp6ny9ppcl-coreutils-8.29/libexec  /nix/store/r5g3kfqkf2hsbp00l6mjldrp6ny9ppcl-coreutils-8.29/bin
patching script interpreter paths in /nix/store/r5g3kfqkf2hsbp00l6mjldrp6ny9ppcl-coreutils-8.29
strip is /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/strip
patching script interpreter paths in /nix/store/1mq6swg4c9nk391ixmgcjxfjbjv9aamm-coreutils-8.29-info
/nix/store/r5g3kfqkf2hsbp00l6mjldrp6ny9ppcl-coreutils-8.29
```
