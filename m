From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: symlink include/ to lib/
Date: Mon, 26 Mar 2018 13:50:24 +0000
Message-ID: <37865.c376172578@nixpkgs.nixlore.dev>
In-Reply-To: <37865@nixpkgs.nixlore.dev>
References: <37865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37865#issuecomment-376172578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37865&attempt_id=03ca7ed9-8c61-48f5-88d0-181d4540e084)

Attempted: gnulib

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash
make: Nothing to be done for 'all'.
installing
/nix/store/6rfmkma0nw1wxvy7g7f8g8mqqr9ihj4p-gnulib-20180226
```
