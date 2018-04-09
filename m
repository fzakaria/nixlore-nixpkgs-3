From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: pipenv: 10.1.2 -> 11.9.0
Date: Mon, 09 Apr 2018 17:20:54 +0000
Message-ID: <38655.c379828089@nixpkgs.nixlore.dev>
In-Reply-To: <38655@nixpkgs.nixlore.dev>
References: <38655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38655#issuecomment-379828089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38655&attempt_id=aaedb28d-54a7-4327-ad60-45fd38befda5)

Attempted: pipenv

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z5s29dz37iir3fgz8vxj0y4qckphns2z-pipenv-11.9.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z5s29dz37iir3fgz8vxj0y4qckphns2z-pipenv-11.9.0/bin
patching script interpreter paths in /nix/store/z5s29dz37iir3fgz8vxj0y4qckphns2z-pipenv-11.9.0
checking for references to /build in /nix/store/z5s29dz37iir3fgz8vxj0y4qckphns2z-pipenv-11.9.0...
```
