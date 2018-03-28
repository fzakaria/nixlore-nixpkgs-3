From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.0.1 -> 2.3.1
Date: Wed, 28 Mar 2018 15:30:13 +0000
Message-ID: <38000.c376929432@nixpkgs.nixlore.dev>
In-Reply-To: <38000@nixpkgs.nixlore.dev>
References: <38000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38000#issuecomment-376929432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38000&attempt_id=09a59d21-2472-41b3-9266-c8880a6c783f)

Attempted: dovecot

The following builds were skipped because they don't evaluate on x86_64-darwin: dovecotWithPgSQL, dovecot_pigeonhole

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-dovecot-2.3.1.drv-0/dovecot-2.3.1/doc'
make[1]: Leaving directory '/private/tmp/nix-build-dovecot-2.3.1.drv-0/dovecot-2.3.1/doc'
post-installation fixup
gzipping man pages under /nix/store/n3ygk44rlj063bcm3js1daqs6vyw4jih-dovecot-2.3.1/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n3ygk44rlj063bcm3js1daqs6vyw4jih-dovecot-2.3.1/lib  /nix/store/n3ygk44rlj063bcm3js1daqs6vyw4jih-dovecot-2.3.1/libexec  /nix/store/n3ygk44rlj063bcm3js1daqs6vyw4jih-dovecot-2.3.1/bin  /nix/store/n3ygk44rlj063bcm3js1daqs6vyw4jih-dovecot-2.3.1/sbin
patching script interpreter paths in /nix/store/n3ygk44rlj063bcm3js1daqs6vyw4jih-dovecot-2.3.1
/nix/store/n3ygk44rlj063bcm3js1daqs6vyw4jih-dovecot-2.3.1/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
moving /nix/store/n3ygk44rlj063bcm3js1daqs6vyw4jih-dovecot-2.3.1/sbin/* to /nix/store/n3ygk44rlj063bcm3js1daqs6vyw4jih-dovecot-2.3.1/bin
/nix/store/n3ygk44rlj063bcm3js1daqs6vyw4jih-dovecot-2.3.1
```
