From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build more commands from Apple's system_cmds
Date: Wed, 11 Apr 2018 02:29:15 +0000
Message-ID: <38715.c380306557@nixpkgs.nixlore.dev>
In-Reply-To: <38715@nixpkgs.nixlore.dev>
References: <38715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38715#issuecomment-380306557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38715&attempt_id=f644bcd5-bb1e-4724-bc30-ca56d9805474)

Attempted: openbsm, openpam

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-openbsm-1.1.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-openbsm-1.1.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/na3v6h3w8g3qys37s03p1vh4r8sfqwy8-openbsm-1.1/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/na3v6h3w8g3qys37s03p1vh4r8sfqwy8-openbsm-1.1/lib  /nix/store/na3v6h3w8g3qys37s03p1vh4r8sfqwy8-openbsm-1.1/sbin
patching script interpreter paths in /nix/store/na3v6h3w8g3qys37s03p1vh4r8sfqwy8-openbsm-1.1
moving /nix/store/na3v6h3w8g3qys37s03p1vh4r8sfqwy8-openbsm-1.1/sbin/* to /nix/store/na3v6h3w8g3qys37s03p1vh4r8sfqwy8-openbsm-1.1/bin
/nix/store/na3v6h3w8g3qys37s03p1vh4r8sfqwy8-openbsm-1.1
/nix/store/y0dk3fjjb9y53qp6kxl3gdbfff3wva3v-openpam-20170430
```
