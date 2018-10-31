From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update some elementary thirdparty apps
Date: Wed, 31 Oct 2018 23:21:55 +0000
Message-ID: <49560.c434880620@nixpkgs.nixlore.dev>
In-Reply-To: <49560@nixpkgs.nixlore.dev>
References: <49560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49560#issuecomment-434880620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49560&attempt_id=3ad1afd2-cab6-4b74-8ca1-24d3de5a2e58)

Attempted: aesop, bookworm, hashit, notejot, quilter, regextester, spice-up

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/v4alaz0jglb6q9cx4rsp5mx3by8y8r7l-quilter-1.6.8/bin/com.github.lainsce.quilter
shrinking RPATHs of ELF executables and libraries in /nix/store/v4alaz0jglb6q9cx4rsp5mx3by8y8r7l-quilter-1.6.8
shrinking /nix/store/v4alaz0jglb6q9cx4rsp5mx3by8y8r7l-quilter-1.6.8/bin/.com.github.lainsce.quilter-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4alaz0jglb6q9cx4rsp5mx3by8y8r7l-quilter-1.6.8/bin
patching script interpreter paths in /nix/store/v4alaz0jglb6q9cx4rsp5mx3by8y8r7l-quilter-1.6.8
checking for references to /build in /nix/store/v4alaz0jglb6q9cx4rsp5mx3by8y8r7l-quilter-1.6.8...
error: build of '/nix/store/2zr7z5in56j1hznav5iwz5xvadh8f3wf-bookworm-2018-10-21.drv' failed
```
