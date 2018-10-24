From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.python-caja: 1.20.0 -> 1.20.1
Date: Wed, 24 Oct 2018 18:32:52 +0000
Message-ID: <49065.c432776872@nixpkgs.nixlore.dev>
In-Reply-To: <49065@nixpkgs.nixlore.dev>
References: <49065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49065#issuecomment-432776872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49065&attempt_id=7c0f8f70-b6a0-4268-b370-a6bcc7875dfa)

Attempted: mate.python-caja

Partial log (click to expand)
```
make[1]: Leaving directory '/build/python-caja-1.20.1'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iwq7gq5d30pjpna1l7z6023mgqb4l5hp-python-caja-1.20.1
shrinking /nix/store/iwq7gq5d30pjpna1l7z6023mgqb4l5hp-python-caja-1.20.1/lib/caja/extensions-2.0/libcaja-python.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iwq7gq5d30pjpna1l7z6023mgqb4l5hp-python-caja-1.20.1/lib
patching script interpreter paths in /nix/store/iwq7gq5d30pjpna1l7z6023mgqb4l5hp-python-caja-1.20.1
checking for references to /build in /nix/store/iwq7gq5d30pjpna1l7z6023mgqb4l5hp-python-caja-1.20.1...
/nix/store/iwq7gq5d30pjpna1l7z6023mgqb4l5hp-python-caja-1.20.1
```
