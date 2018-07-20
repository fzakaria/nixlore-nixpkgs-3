From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdocker: init at unstable-2018-07-17
Date: Fri, 20 Jul 2018 06:27:44 +0000
Message-ID: <43686.c406501788@nixpkgs.nixlore.dev>
In-Reply-To: <43686@nixpkgs.nixlore.dev>
References: <43686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43686#issuecomment-406501788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43686&attempt_id=e423c62f-a7da-4be8-a6f1-c77d3b340a6c)

Attempted: rdocker

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kcr06vmi43rbpywpb3pzmm43yf2qbhlf-rdocker-unstable-2018-07-17
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kcr06vmi43rbpywpb3pzmm43yf2qbhlf-rdocker-unstable-2018-07-17/bin
patching script interpreter paths in /nix/store/kcr06vmi43rbpywpb3pzmm43yf2qbhlf-rdocker-unstable-2018-07-17
/nix/store/kcr06vmi43rbpywpb3pzmm43yf2qbhlf-rdocker-unstable-2018-07-17/bin/rdocker: interpreter directive changed from "/bin/bash" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/kcr06vmi43rbpywpb3pzmm43yf2qbhlf-rdocker-unstable-2018-07-17...
/nix/store/kcr06vmi43rbpywpb3pzmm43yf2qbhlf-rdocker-unstable-2018-07-17
```
