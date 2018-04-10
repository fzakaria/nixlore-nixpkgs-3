From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: Install shell completion scripts
Date: Tue, 10 Apr 2018 10:33:40 +0000
Message-ID: <38678.c380053061@nixpkgs.nixlore.dev>
In-Reply-To: <38678@nixpkgs.nixlore.dev>
References: <38678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38678#issuecomment-380053061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38678&attempt_id=50c4118d-5ed0-4789-8138-51bb56e0337d)

Attempted: gopass

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mc6j09f4ic1jlqqa6xa5l90s7v3nisnn-gopass-1.6.11-bin/bin
patching script interpreter paths in /nix/store/mc6j09f4ic1jlqqa6xa5l90s7v3nisnn-gopass-1.6.11-bin
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bzhfhmkv5y1nlmlpxp39pzl8iyygnjh0-gopass-1.6.11
/nix/store/bzhfhmkv5y1nlmlpxp39pzl8iyygnjh0-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/github.com/gdamore/tcell/terminfo/mkdatabase.sh: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/bzhfhmkv5y1nlmlpxp39pzl8iyygnjh0-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/bzhfhmkv5y1nlmlpxp39pzl8iyygnjh0-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/mc6j09f4ic1jlqqa6xa5l90s7v3nisnn-gopass-1.6.11-bin
```
