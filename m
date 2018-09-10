From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Antimony
Date: Mon, 10 Sep 2018 15:32:04 +0000
Message-ID: <46486.c419956171@nixpkgs.nixlore.dev>
In-Reply-To: <46486@nixpkgs.nixlore.dev>
References: <46486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46486#issuecomment-419956171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46486&attempt_id=de98a601-0dba-406d-84dc-0881cd78da3d)

Attempted: antimony

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/adsds6nk6ab9g5nfkx0nrsrhwgbd99cy-antimony-2018-07-17
shrinking /nix/store/adsds6nk6ab9g5nfkx0nrsrhwgbd99cy-antimony-2018-07-17/bin/antimony
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/adsds6nk6ab9g5nfkx0nrsrhwgbd99cy-antimony-2018-07-17/bin
patching script interpreter paths in /nix/store/adsds6nk6ab9g5nfkx0nrsrhwgbd99cy-antimony-2018-07-17
checking for references to /build in /nix/store/adsds6nk6ab9g5nfkx0nrsrhwgbd99cy-antimony-2018-07-17...
postPatchMkspecs
/nix/store/adsds6nk6ab9g5nfkx0nrsrhwgbd99cy-antimony-2018-07-17
```
