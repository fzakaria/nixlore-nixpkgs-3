From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.0 -> 2.3.0.1
Date: Sat, 03 Mar 2018 11:46:00 +0000
Message-ID: <36243.c370141441@nixpkgs.nixlore.dev>
In-Reply-To: <36243@nixpkgs.nixlore.dev>
References: <36243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36243#issuecomment-370141441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36243&attempt_id=06283779-2d37-4fc5-8fcb-f703e62bd30d)

Partial log (click to expand)
```
shrinking /nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1/bin/doveconf
shrinking /nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1/bin/doveadm
gzipping man pages under /nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1/lib  /nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1/libexec  /nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1/bin  /nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1/sbin
patching script interpreter paths in /nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1
/nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1...
moving /nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1/sbin/* to /nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1/bin
/nix/store/mimfsk1m1amkf7ldcvm3xxx7vnclyl3c-dovecot-2.3.0.1
```
