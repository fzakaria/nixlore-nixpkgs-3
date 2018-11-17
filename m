From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glogg: init at 1.1.4
Date: Sat, 17 Nov 2018 20:19:39 +0000
Message-ID: <50520.c439644860@nixpkgs.nixlore.dev>
In-Reply-To: <50520@nixpkgs.nixlore.dev>
References: <50520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50520#issuecomment-439644860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50520&attempt_id=393d5eb4-addf-4c89-921b-680df82a10b5)

Attempted: glogg

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ic0k40f44ah7cx4mpjnvsbwzvlza7gdc-glogg-1.1.4
shrinking /nix/store/ic0k40f44ah7cx4mpjnvsbwzvlza7gdc-glogg-1.1.4/bin/glogg
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ic0k40f44ah7cx4mpjnvsbwzvlza7gdc-glogg-1.1.4/bin
patching script interpreter paths in /nix/store/ic0k40f44ah7cx4mpjnvsbwzvlza7gdc-glogg-1.1.4
checking for references to /build in /nix/store/ic0k40f44ah7cx4mpjnvsbwzvlza7gdc-glogg-1.1.4...
postPatchMkspecs
/nix/store/ic0k40f44ah7cx4mpjnvsbwzvlza7gdc-glogg-1.1.4
```
