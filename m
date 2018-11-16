From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: add a symlink from bin/gnulib-tool to gnulib-tool
Date: Fri, 16 Nov 2018 19:22:52 +0000
Message-ID: <47930.c439499325@nixpkgs.nixlore.dev>
In-Reply-To: <47930@nixpkgs.nixlore.dev>
References: <47930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47930#issuecomment-439499325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47930&attempt_id=4da67e27-b7f7-42c7-a90c-9fa75a24d843)

Attempted: gnulib

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash
make: Nothing to be done for 'all'.
installing
/nix/store/ic2grcfp0181w9r00ixznxi5qjkr8prl-gnulib-20180226
```
