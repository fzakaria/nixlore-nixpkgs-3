From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gron: 0.5.2 -> 0.6.0
Date: Sat, 27 Oct 2018 16:49:12 +0000
Message-ID: <49282.c433636517@nixpkgs.nixlore.dev>
In-Reply-To: <49282@nixpkgs.nixlore.dev>
References: <49282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49282#issuecomment-433636517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49282&attempt_id=660a6458-8a54-4a2e-b9c9-77bc35fbe76e)

Attempted: gron

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mqq9dh74n64b4wsgagcqrsqwsvxfnn9g-gron-0.6.0-bin
shrinking /nix/store/mqq9dh74n64b4wsgagcqrsqwsvxfnn9g-gron-0.6.0-bin/bin/gron
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mqq9dh74n64b4wsgagcqrsqwsvxfnn9g-gron-0.6.0-bin/bin
patching script interpreter paths in /nix/store/mqq9dh74n64b4wsgagcqrsqwsvxfnn9g-gron-0.6.0-bin
checking for references to /build in /nix/store/mqq9dh74n64b4wsgagcqrsqwsvxfnn9g-gron-0.6.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/mqq9dh74n64b4wsgagcqrsqwsvxfnn9g-gron-0.6.0-bin
```
