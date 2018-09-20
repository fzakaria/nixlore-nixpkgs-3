From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.3 -> 4.4.7
Date: Thu, 20 Sep 2018 23:46:09 +0000
Message-ID: <47076.c423369471@nixpkgs.nixlore.dev>
In-Reply-To: <47076@nixpkgs.nixlore.dev>
References: <47076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47076#issuecomment-423369471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47076&attempt_id=96f8a5e5-7997-475a-9e32-97ca4d7e1c9b)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/2ixj4wld1xyxwzvzhmvzw9d02bdfqmgq-eid-mw-4.4.7/libexec/beid-askpin
shrinking /nix/store/2ixj4wld1xyxwzvzhmvzw9d02bdfqmgq-eid-mw-4.4.7/lib/libeidviewer.so.0.1.0
shrinking /nix/store/2ixj4wld1xyxwzvzhmvzw9d02bdfqmgq-eid-mw-4.4.7/lib/libbeidpkcs11.so.0.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ixj4wld1xyxwzvzhmvzw9d02bdfqmgq-eid-mw-4.4.7/lib  /nix/store/2ixj4wld1xyxwzvzhmvzw9d02bdfqmgq-eid-mw-4.4.7/libexec  /nix/store/2ixj4wld1xyxwzvzhmvzw9d02bdfqmgq-eid-mw-4.4.7/bin
patching script interpreter paths in /nix/store/2ixj4wld1xyxwzvzhmvzw9d02bdfqmgq-eid-mw-4.4.7
/nix/store/2ixj4wld1xyxwzvzhmvzw9d02bdfqmgq-eid-mw-4.4.7/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/2ixj4wld1xyxwzvzhmvzw9d02bdfqmgq-eid-mw-4.4.7/bin/beid-update-nssdb: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/2ixj4wld1xyxwzvzhmvzw9d02bdfqmgq-eid-mw-4.4.7...
/nix/store/2ixj4wld1xyxwzvzhmvzw9d02bdfqmgq-eid-mw-4.4.7
```
