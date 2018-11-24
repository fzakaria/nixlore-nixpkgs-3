From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.3 -> 2.3.4, dovecot_pigeonhole: 0.5.3 -> 0.5.4
Date: Sat, 24 Nov 2018 16:28:30 +0000
Message-ID: <50986.c441379207@nixpkgs.nixlore.dev>
In-Reply-To: <50986@nixpkgs.nixlore.dev>
References: <50986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50986#issuecomment-441379207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50986&attempt_id=9e2717c5-727d-4441-96f8-821ab796eb9a)

Attempted: dovecot

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-dovecot-2.3.4.drv-0/dovecot-2.3.4/doc'
make[1]: Leaving directory '/private/tmp/nix-build-dovecot-2.3.4.drv-0/dovecot-2.3.4/doc'
post-installation fixup
gzipping man pages under /nix/store/kdj5yxkyr8nwmd74ak2qfwihajpiji0y-dovecot-2.3.4/share/man/
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kdj5yxkyr8nwmd74ak2qfwihajpiji0y-dovecot-2.3.4/lib  /nix/store/kdj5yxkyr8nwmd74ak2qfwihajpiji0y-dovecot-2.3.4/libexec  /nix/store/kdj5yxkyr8nwmd74ak2qfwihajpiji0y-dovecot-2.3.4/bin  /nix/store/kdj5yxkyr8nwmd74ak2qfwihajpiji0y-dovecot-2.3.4/sbin
patching script interpreter paths in /nix/store/kdj5yxkyr8nwmd74ak2qfwihajpiji0y-dovecot-2.3.4
/nix/store/kdj5yxkyr8nwmd74ak2qfwihajpiji0y-dovecot-2.3.4/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
moving /nix/store/kdj5yxkyr8nwmd74ak2qfwihajpiji0y-dovecot-2.3.4/sbin/* to /nix/store/kdj5yxkyr8nwmd74ak2qfwihajpiji0y-dovecot-2.3.4/bin
/nix/store/kdj5yxkyr8nwmd74ak2qfwihajpiji0y-dovecot-2.3.4
```
