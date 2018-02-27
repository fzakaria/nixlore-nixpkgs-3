From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.6.7 -> 1.6.11
Date: Tue, 27 Feb 2018 15:52:25 +0000
Message-ID: <35845.c368925054@nixpkgs.nixlore.dev>
In-Reply-To: <35845@nixpkgs.nixlore.dev>
References: <35845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35845#issuecomment-368925054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35845&attempt_id=c351e9bd-b64b-4cc5-8c92-51d9af2f3c36)

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3cn36r39gqdz66j6njqi6iabvs1j5i4f-gopass-1.6.11-bin/bin
patching script interpreter paths in /nix/store/3cn36r39gqdz66j6njqi6iabvs1j5i4f-gopass-1.6.11-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/52wlbfqgb25dask4w4r2lv9j623il66q-gopass-1.6.11
/nix/store/52wlbfqgb25dask4w4r2lv9j623il66q-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/52wlbfqgb25dask4w4r2lv9j623il66q-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/52wlbfqgb25dask4w4r2lv9j623il66q-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/github.com/gdamore/tcell/terminfo/mkdatabase.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/3cn36r39gqdz66j6njqi6iabvs1j5i4f-gopass-1.6.11-bin
```
