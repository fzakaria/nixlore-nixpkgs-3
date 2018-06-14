From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byacc: 20180525 -> 20180609
Date: Thu, 14 Jun 2018 23:59:09 +0000
Message-ID: <42058.c397473034@nixpkgs.nixlore.dev>
In-Reply-To: <42058@nixpkgs.nixlore.dev>
References: <42058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42058#issuecomment-397473034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42058&attempt_id=330eae6c-b5a0-410d-993e-2e125cfa2bad)

Attempted: byacc

Partial log (click to expand)
```
mkdir -p /nix/store/czv2lxsf60rp1lnrq0gl688rs2n7vgbn-byacc-20180609/bin
mkdir -p /nix/store/czv2lxsf60rp1lnrq0gl688rs2n7vgbn-byacc-20180609/share/man/man1
/nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c yacc /nix/store/czv2lxsf60rp1lnrq0gl688rs2n7vgbn-byacc-20180609/bin/`echo yacc        | sed 's/$//'       |sed 's,x,x,'|sed 's/$//'`
/nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c -m 644 ./yacc.1 /nix/store/czv2lxsf60rp1lnrq0gl688rs2n7vgbn-byacc-20180609/share/man/man1/`echo yacc.1| sed 's/1$//'|sed 's,x,x,'|sed 's/$/1/'`
post-installation fixup
gzipping man pages under /nix/store/czv2lxsf60rp1lnrq0gl688rs2n7vgbn-byacc-20180609/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/czv2lxsf60rp1lnrq0gl688rs2n7vgbn-byacc-20180609/bin
patching script interpreter paths in /nix/store/czv2lxsf60rp1lnrq0gl688rs2n7vgbn-byacc-20180609
/nix/store/czv2lxsf60rp1lnrq0gl688rs2n7vgbn-byacc-20180609
```
