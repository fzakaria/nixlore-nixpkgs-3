From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.foolscap: 0.12.6 -> 0.13.1
Date: Mon, 29 Oct 2018 11:04:02 +0000
Message-ID: <49012.c433870496@nixpkgs.nixlore.dev>
In-Reply-To: <49012@nixpkgs.nixlore.dev>
References: <49012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49012#issuecomment-433870496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49012&attempt_id=dae05d41-0150-4e1c-b298-2f1afebc07ca)

Attempted: python27Packages.foolscap

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hpl6k7q59m79qqys3wa1x4d08rrqb353-python2.7-foolscap-0.13.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hpl6k7q59m79qqys3wa1x4d08rrqb353-python2.7-foolscap-0.13.1/lib  /nix/store/hpl6k7q59m79qqys3wa1x4d08rrqb353-python2.7-foolscap-0.13.1/bin
patching script interpreter paths in /nix/store/hpl6k7q59m79qqys3wa1x4d08rrqb353-python2.7-foolscap-0.13.1
checking for references to /build in /nix/store/hpl6k7q59m79qqys3wa1x4d08rrqb353-python2.7-foolscap-0.13.1...
wrapping `/nix/store/hpl6k7q59m79qqys3wa1x4d08rrqb353-python2.7-foolscap-0.13.1/bin/flogtool'...
wrapping `/nix/store/hpl6k7q59m79qqys3wa1x4d08rrqb353-python2.7-foolscap-0.13.1/bin/flappclient'...
wrapping `/nix/store/hpl6k7q59m79qqys3wa1x4d08rrqb353-python2.7-foolscap-0.13.1/bin/flappserver'...
running install tests
/nix/store/hpl6k7q59m79qqys3wa1x4d08rrqb353-python2.7-foolscap-0.13.1
```
