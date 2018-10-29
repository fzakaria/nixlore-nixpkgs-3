From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: 1.5.0 -> 1.6.4
Date: Mon, 29 Oct 2018 10:55:31 +0000
Message-ID: <49307.c433868036@nixpkgs.nixlore.dev>
In-Reply-To: <49307@nixpkgs.nixlore.dev>
References: <49307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49307#issuecomment-433868036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49307&attempt_id=c3c614d8-6e89-4f0d-a403-a8442d699271)

Attempted: ahoviewer

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nmjarm33rksk7nhabygpzpx9z9cgly4r-ahoviewer-1.6.4
shrinking /nix/store/nmjarm33rksk7nhabygpzpx9z9cgly4r-ahoviewer-1.6.4/bin/.ahoviewer-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmjarm33rksk7nhabygpzpx9z9cgly4r-ahoviewer-1.6.4/bin
patching script interpreter paths in /nix/store/nmjarm33rksk7nhabygpzpx9z9cgly4r-ahoviewer-1.6.4
checking for references to /build in /nix/store/nmjarm33rksk7nhabygpzpx9z9cgly4r-ahoviewer-1.6.4...
/nix/store/nmjarm33rksk7nhabygpzpx9z9cgly4r-ahoviewer-1.6.4
```
