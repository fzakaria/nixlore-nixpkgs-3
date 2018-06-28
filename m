From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.2 -> 4.4.3
Date: Thu, 28 Jun 2018 06:13:59 +0000
Message-ID: <42711.c400923253@nixpkgs.nixlore.dev>
In-Reply-To: <42711@nixpkgs.nixlore.dev>
References: <42711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42711#issuecomment-400923253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42711&attempt_id=be5d8c96-42dd-414e-bf79-57a93784d96f)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/9fk73wi3l39x15xir045zkkrx1ncyb2b-eid-mw-4.4.3/libexec/beid-askpin
shrinking /nix/store/9fk73wi3l39x15xir045zkkrx1ncyb2b-eid-mw-4.4.3/lib/libeidviewer.so.0.1.0
shrinking /nix/store/9fk73wi3l39x15xir045zkkrx1ncyb2b-eid-mw-4.4.3/lib/libbeidpkcs11.so.0.0.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9fk73wi3l39x15xir045zkkrx1ncyb2b-eid-mw-4.4.3/lib  /nix/store/9fk73wi3l39x15xir045zkkrx1ncyb2b-eid-mw-4.4.3/libexec  /nix/store/9fk73wi3l39x15xir045zkkrx1ncyb2b-eid-mw-4.4.3/bin
patching script interpreter paths in /nix/store/9fk73wi3l39x15xir045zkkrx1ncyb2b-eid-mw-4.4.3
/nix/store/9fk73wi3l39x15xir045zkkrx1ncyb2b-eid-mw-4.4.3/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/9fk73wi3l39x15xir045zkkrx1ncyb2b-eid-mw-4.4.3/bin/beid-update-nssdb: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/9fk73wi3l39x15xir045zkkrx1ncyb2b-eid-mw-4.4.3...
/nix/store/9fk73wi3l39x15xir045zkkrx1ncyb2b-eid-mw-4.4.3
```
