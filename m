From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Wed, 07 Nov 2018 08:54:26 +0000
Message-ID: <49776.c436550526@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-436550526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=a6f97b53-d435-4e08-a5e6-4a85613dd5b9)

Attempted: petsc, shogun, giac, openblas

The following builds were skipped because they don't evaluate on aarch64-linux: openmodelica

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhx8pb4n2pilbi2aq2621y4m7g0wy3mm-giac-1.4.9-59/lib  /nix/store/nhx8pb4n2pilbi2aq2621y4m7g0wy3mm-giac-1.4.9-59/bin
patching script interpreter paths in /nix/store/nhx8pb4n2pilbi2aq2621y4m7g0wy3mm-giac-1.4.9-59
/nix/store/nhx8pb4n2pilbi2aq2621y4m7g0wy3mm-giac-1.4.9-59/bin/pgiac: interpreter directive changed from "/usr/bin/perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/nhx8pb4n2pilbi2aq2621y4m7g0wy3mm-giac-1.4.9-59...
shrinking RPATHs of ELF executables and libraries in /nix/store/k09lcz1hwbind8nmsqxmzj1jcxv7ypq3-giac-1.4.9-59-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k09lcz1hwbind8nmsqxmzj1jcxv7ypq3-giac-1.4.9-59-doc
checking for references to /build in /nix/store/k09lcz1hwbind8nmsqxmzj1jcxv7ypq3-giac-1.4.9-59-doc...
error: build of '/nix/store/ld2f5bph5s5iv4z0bmdl7nxwy9a5smvs-shogun-6.0.0.drv' failed
```
