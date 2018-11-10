From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.8 -> 4.4.9
Date: Sat, 10 Nov 2018 05:02:15 +0000
Message-ID: <50123.c437558752@nixpkgs.nixlore.dev>
In-Reply-To: <50123@nixpkgs.nixlore.dev>
References: <50123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50123#issuecomment-437558752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50123&attempt_id=c74a2b6f-01c7-42e2-aa99-7dc0058e018e)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/qb8cgmg00dc1pdczhy69w2ay6flhj0kq-eid-mw-4.4.9/libexec/beid-askpin
shrinking /nix/store/qb8cgmg00dc1pdczhy69w2ay6flhj0kq-eid-mw-4.4.9/lib/libeidviewer.so.0.1.0
shrinking /nix/store/qb8cgmg00dc1pdczhy69w2ay6flhj0kq-eid-mw-4.4.9/lib/libbeidpkcs11.so.0.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qb8cgmg00dc1pdczhy69w2ay6flhj0kq-eid-mw-4.4.9/lib  /nix/store/qb8cgmg00dc1pdczhy69w2ay6flhj0kq-eid-mw-4.4.9/libexec  /nix/store/qb8cgmg00dc1pdczhy69w2ay6flhj0kq-eid-mw-4.4.9/bin
patching script interpreter paths in /nix/store/qb8cgmg00dc1pdczhy69w2ay6flhj0kq-eid-mw-4.4.9
/nix/store/qb8cgmg00dc1pdczhy69w2ay6flhj0kq-eid-mw-4.4.9/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/qb8cgmg00dc1pdczhy69w2ay6flhj0kq-eid-mw-4.4.9/bin/beid-update-nssdb: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/qb8cgmg00dc1pdczhy69w2ay6flhj0kq-eid-mw-4.4.9...
/nix/store/qb8cgmg00dc1pdczhy69w2ay6flhj0kq-eid-mw-4.4.9
```
