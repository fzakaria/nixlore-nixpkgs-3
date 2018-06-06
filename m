From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.1 -> 4.4.2
Date: Wed, 06 Jun 2018 12:23:11 +0000
Message-ID: <41571.c395049528@nixpkgs.nixlore.dev>
In-Reply-To: <41571@nixpkgs.nixlore.dev>
References: <41571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41571#issuecomment-395049528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41571&attempt_id=be5b9c12-6aea-487b-9842-4a9e5a1f4520)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/z8vdl8h0zc9dcpzadvbg6k5mgcb6z7pr-eid-mw-4.4.2/libexec/beid-askpin
shrinking /nix/store/z8vdl8h0zc9dcpzadvbg6k5mgcb6z7pr-eid-mw-4.4.2/lib/libeidviewer.so.0.1.0
shrinking /nix/store/z8vdl8h0zc9dcpzadvbg6k5mgcb6z7pr-eid-mw-4.4.2/lib/libbeidpkcs11.so.0.0.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z8vdl8h0zc9dcpzadvbg6k5mgcb6z7pr-eid-mw-4.4.2/lib  /nix/store/z8vdl8h0zc9dcpzadvbg6k5mgcb6z7pr-eid-mw-4.4.2/libexec  /nix/store/z8vdl8h0zc9dcpzadvbg6k5mgcb6z7pr-eid-mw-4.4.2/bin
patching script interpreter paths in /nix/store/z8vdl8h0zc9dcpzadvbg6k5mgcb6z7pr-eid-mw-4.4.2
/nix/store/z8vdl8h0zc9dcpzadvbg6k5mgcb6z7pr-eid-mw-4.4.2/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/z8vdl8h0zc9dcpzadvbg6k5mgcb6z7pr-eid-mw-4.4.2/bin/beid-update-nssdb: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/z8vdl8h0zc9dcpzadvbg6k5mgcb6z7pr-eid-mw-4.4.2...
/nix/store/z8vdl8h0zc9dcpzadvbg6k5mgcb6z7pr-eid-mw-4.4.2
```
