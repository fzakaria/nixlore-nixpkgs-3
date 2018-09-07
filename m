From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.17 -> 1.18
Date: Fri, 07 Sep 2018 05:57:35 +0000
Message-ID: <46285.c419331603@nixpkgs.nixlore.dev>
In-Reply-To: <46285@nixpkgs.nixlore.dev>
References: <46285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46285#issuecomment-419331603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46285&attempt_id=cf8d1afb-321e-4e98-95fb-c89c6ae43ae2)

Attempted: gdbm

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gdbm-1.18.drv-0/gdbm-1.18'
make[1]: Leaving directory '/private/tmp/nix-build-gdbm-1.18.drv-0/gdbm-1.18'
post-installation fixup
gzipping man pages under /nix/store/hwi3mqapx1d3gpgbn3mrc0x4vivrbaq6-gdbm-1.18/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hwi3mqapx1d3gpgbn3mrc0x4vivrbaq6-gdbm-1.18/lib  /nix/store/hwi3mqapx1d3gpgbn3mrc0x4vivrbaq6-gdbm-1.18/bin
patching script interpreter paths in /nix/store/hwi3mqapx1d3gpgbn3mrc0x4vivrbaq6-gdbm-1.18
/nix/store/hwi3mqapx1d3gpgbn3mrc0x4vivrbaq6-gdbm-1.18
```
