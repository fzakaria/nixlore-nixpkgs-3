From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud91: 9.1.3 -> 10.0.7
Date: Wed, 21 Mar 2018 06:57:17 +0000
Message-ID: <37538.c374847714@nixpkgs.nixlore.dev>
In-Reply-To: <37538@nixpkgs.nixlore.dev>
References: <37538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37538#issuecomment-374847714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37538&attempt_id=6a9dec4c-a206-4697-8da0-eba2a25e7b43)

Attempted: owncloud91

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g9wsy7vpngqyd074jnqyn6gkjh9a0vg7-owncloud-10.0.7
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g9wsy7vpngqyd074jnqyn6gkjh9a0vg7-owncloud-10.0.7/lib
patching script interpreter paths in /nix/store/g9wsy7vpngqyd074jnqyn6gkjh9a0vg7-owncloud-10.0.7
checking for references to /build in /nix/store/g9wsy7vpngqyd074jnqyn6gkjh9a0vg7-owncloud-10.0.7...
/nix/store/g9wsy7vpngqyd074jnqyn6gkjh9a0vg7-owncloud-10.0.7
```
