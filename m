From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gron: 0.5.2 -> 0.6.0
Date: Sun, 28 Oct 2018 22:32:08 +0000
Message-ID: <49282.c433747870@nixpkgs.nixlore.dev>
In-Reply-To: <49282@nixpkgs.nixlore.dev>
References: <49282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49282#issuecomment-433747870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49282&attempt_id=00e52c87-0e17-4258-8f0b-0b80d24f75b8)

Attempted: gron

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rz9508ayc1if8j8qnsm6dynzl579a6im-gron-0.6.0-bin
shrinking /nix/store/rz9508ayc1if8j8qnsm6dynzl579a6im-gron-0.6.0-bin/bin/gron
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rz9508ayc1if8j8qnsm6dynzl579a6im-gron-0.6.0-bin/bin
patching script interpreter paths in /nix/store/rz9508ayc1if8j8qnsm6dynzl579a6im-gron-0.6.0-bin
checking for references to /build in /nix/store/rz9508ayc1if8j8qnsm6dynzl579a6im-gron-0.6.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/rz9508ayc1if8j8qnsm6dynzl579a6im-gron-0.6.0-bin
```
