From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owl-lisp: 0.1.15 -> 0.1.16
Date: Fri, 08 Jun 2018 08:56:47 +0000
Message-ID: <41663.c395696801@nixpkgs.nixlore.dev>
In-Reply-To: <41663@nixpkgs.nixlore.dev>
References: <41663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41663#issuecomment-395696801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41663&attempt_id=bd3b164e-6ae9-4588-8e74-9fb5e0295b37)

Attempted: owl-lisp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ypw6zg15a0jgyr35125wcpi2f68dwcx-owl-lisp-0.1.16
shrinking /nix/store/5ypw6zg15a0jgyr35125wcpi2f68dwcx-owl-lisp-0.1.16/bin/ovm
shrinking /nix/store/5ypw6zg15a0jgyr35125wcpi2f68dwcx-owl-lisp-0.1.16/bin/ol
gzipping man pages under /nix/store/5ypw6zg15a0jgyr35125wcpi2f68dwcx-owl-lisp-0.1.16/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ypw6zg15a0jgyr35125wcpi2f68dwcx-owl-lisp-0.1.16/bin
patching script interpreter paths in /nix/store/5ypw6zg15a0jgyr35125wcpi2f68dwcx-owl-lisp-0.1.16
checking for references to /build in /nix/store/5ypw6zg15a0jgyr35125wcpi2f68dwcx-owl-lisp-0.1.16...
/nix/store/5ypw6zg15a0jgyr35125wcpi2f68dwcx-owl-lisp-0.1.16
```
