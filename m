From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [darwin] Security fixes
Date: Thu, 12 Apr 2018 19:26:01 +0000
Message-ID: <38865.c380917689@nixpkgs.nixlore.dev>
In-Reply-To: <38865@nixpkgs.nixlore.dev>
References: <38865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38865#issuecomment-380917689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38865&attempt_id=88bd61eb-9d3d-4f18-97a5-6c22103c35a6)

Attempted: antlr, pbzx, xcbuild

Partial log (click to expand)
```
/bin/echo "installation done"
installation done
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iydvypslm2gx6b1zqsr3hjlhivy5l3q7-antlr-2.7.7/lib  /nix/store/iydvypslm2gx6b1zqsr3hjlhivy5l3q7-antlr-2.7.7/bin  /nix/store/iydvypslm2gx6b1zqsr3hjlhivy5l3q7-antlr-2.7.7/sbin
patching script interpreter paths in /nix/store/iydvypslm2gx6b1zqsr3hjlhivy5l3q7-antlr-2.7.7
/nix/store/iydvypslm2gx6b1zqsr3hjlhivy5l3q7-antlr-2.7.7/bin/antlr: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/iydvypslm2gx6b1zqsr3hjlhivy5l3q7-antlr-2.7.7/bin/antlr-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/iydvypslm2gx6b1zqsr3hjlhivy5l3q7-antlr-2.7.7/sbin/pyantlr.sh: interpreter directive changed from "/usr/bin/env python" to "/nix/store/10f4qxb00wk9j6cicd9h1qzwqgnc36ji-python-2.7.14/bin/python"
moving /nix/store/iydvypslm2gx6b1zqsr3hjlhivy5l3q7-antlr-2.7.7/sbin/* to /nix/store/iydvypslm2gx6b1zqsr3hjlhivy5l3q7-antlr-2.7.7/bin
```
