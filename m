From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 20kly: init at 1.4
Date: Wed, 15 Aug 2018 22:19:45 +0000
Message-ID: <45056.c413356897@nixpkgs.nixlore.dev>
In-Reply-To: <45056@nixpkgs.nixlore.dev>
References: <45056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45056#issuecomment-413356897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45056&attempt_id=4233b8f8-dcc2-44a2-9855-f9b76f763914)

Attempted: _20kly

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gxwg46gyh4430vamqs9vql3q6q452i8d-20kly-1.4
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gxwg46gyh4430vamqs9vql3q6q452i8d-20kly-1.4/bin
patching script interpreter paths in /nix/store/gxwg46gyh4430vamqs9vql3q6q452i8d-20kly-1.4
/nix/store/gxwg46gyh4430vamqs9vql3q6q452i8d-20kly-1.4/share/lightyears: interpreter directive changed from "/usr/bin/python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/gxwg46gyh4430vamqs9vql3q6q452i8d-20kly-1.4/bin/lightyears: interpreter directive changed from "/usr/bin/python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
checking for references to /build in /nix/store/gxwg46gyh4430vamqs9vql3q6q452i8d-20kly-1.4...
wrapping `/nix/store/gxwg46gyh4430vamqs9vql3q6q452i8d-20kly-1.4/bin/lightyears'...
/nix/store/gxwg46gyh4430vamqs9vql3q6q452i8d-20kly-1.4
```
