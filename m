From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-12 -> 7.0.8-14
Date: Sat, 27 Oct 2018 18:38:40 +0000
Message-ID: <49298.c433645021@nixpkgs.nixlore.dev>
In-Reply-To: <49298@nixpkgs.nixlore.dev>
References: <49298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49298#issuecomment-433645021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49298&attempt_id=ad4196b9-5c8a-45d2-9e63-f5e7fe671008)

Attempted: imagemagick7

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/l7qna8ax2z3yy93dl7c5x55l292rxnwl-imagemagick-7.0.8-14-dev/lib  /nix/store/l7qna8ax2z3yy93dl7c5x55l292rxnwl-imagemagick-7.0.8-14-dev/bin
patching script interpreter paths in /nix/store/l7qna8ax2z3yy93dl7c5x55l292rxnwl-imagemagick-7.0.8-14-dev
/nix/store/l7qna8ax2z3yy93dl7c5x55l292rxnwl-imagemagick-7.0.8-14-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/l7qna8ax2z3yy93dl7c5x55l292rxnwl-imagemagick-7.0.8-14-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/l7qna8ax2z3yy93dl7c5x55l292rxnwl-imagemagick-7.0.8-14-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/l7qna8ax2z3yy93dl7c5x55l292rxnwl-imagemagick-7.0.8-14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/xsfsd2jvm0n0q49sw2cdiadhdam5wm1j-imagemagick-7.0.8-14-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xsfsd2jvm0n0q49sw2cdiadhdam5wm1j-imagemagick-7.0.8-14-doc
checking for references to /build in /nix/store/xsfsd2jvm0n0q49sw2cdiadhdam5wm1j-imagemagick-7.0.8-14-doc...
```
