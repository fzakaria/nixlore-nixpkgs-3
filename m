From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cue2pops: init at git-2018-01-04
Date: Wed, 21 Feb 2018 10:10:43 +0000
Message-ID: <35145.c367275726@nixpkgs.nixlore.dev>
In-Reply-To: <35145@nixpkgs.nixlore.dev>
References: <35145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35145#issuecomment-367275726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35145&attempt_id=e35bb067-caf2-4c24-a57d-6ef8fff131fb)

Partial log (click to expand)
```
no configure script, doing nothing
building
build flags: SHELL=/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash CC=cc
cc -Wall -Wextra cue2pops.c -o cue2pops
installing
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/papxknksp4gahww6ms0s4vl7d8s33fd3-cue2pops-git-2018-01-04/bin
patching script interpreter paths in /nix/store/papxknksp4gahww6ms0s4vl7d8s33fd3-cue2pops-git-2018-01-04
/nix/store/papxknksp4gahww6ms0s4vl7d8s33fd3-cue2pops-git-2018-01-04
```
