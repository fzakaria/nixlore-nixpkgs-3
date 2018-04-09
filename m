From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 09 Apr 2018 00:09:22 +0000
Message-ID: <38624.c379594026@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-379594026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38624&attempt_id=bf2e1edc-1e2c-4ee4-9fd2-781d0bfbfc68)

Attempted: antlr, pbzx, xcbuild

Partial log (click to expand)
```
/bin/echo "installation done"
installation done
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cp4m9h5r7y0npzgsizah0q4p94k5xmix-antlr-2.7.7/lib  /nix/store/cp4m9h5r7y0npzgsizah0q4p94k5xmix-antlr-2.7.7/bin  /nix/store/cp4m9h5r7y0npzgsizah0q4p94k5xmix-antlr-2.7.7/sbin
patching script interpreter paths in /nix/store/cp4m9h5r7y0npzgsizah0q4p94k5xmix-antlr-2.7.7
/nix/store/cp4m9h5r7y0npzgsizah0q4p94k5xmix-antlr-2.7.7/bin/antlr: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/cp4m9h5r7y0npzgsizah0q4p94k5xmix-antlr-2.7.7/bin/antlr-config: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/cp4m9h5r7y0npzgsizah0q4p94k5xmix-antlr-2.7.7/sbin/pyantlr.sh: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fqsrb5whxc3w7cvvk4yw6z8pralx2q5l-python-2.7.14/bin/python"
moving /nix/store/cp4m9h5r7y0npzgsizah0q4p94k5xmix-antlr-2.7.7/sbin/* to /nix/store/cp4m9h5r7y0npzgsizah0q4p94k5xmix-antlr-2.7.7/bin
```
