From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byacc: 20180525 -> 20180609
Date: Thu, 14 Jun 2018 23:58:53 +0000
Message-ID: <42058.c397472987@nixpkgs.nixlore.dev>
In-Reply-To: <42058@nixpkgs.nixlore.dev>
References: <42058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42058#issuecomment-397472987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42058&attempt_id=0269c538-b4d1-4e7a-b62a-9aaccc633fc6)

Attempted: byacc

Partial log (click to expand)
```
/nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin/install -c yacc /nix/store/rngxfbcnpk0n5v16msm7dhg609xfg5jp-byacc-20180609/bin/`echo yacc        | sed 's/$//'       |sed 's,x,x,'|sed 's/$//'`
/nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin/install -c -m 644 ./yacc.1 /nix/store/rngxfbcnpk0n5v16msm7dhg609xfg5jp-byacc-20180609/share/man/man1/`echo yacc.1| sed 's/1$//'|sed 's,x,x,'|sed 's/$/1/'`
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rngxfbcnpk0n5v16msm7dhg609xfg5jp-byacc-20180609
shrinking /nix/store/rngxfbcnpk0n5v16msm7dhg609xfg5jp-byacc-20180609/bin/yacc
gzipping man pages under /nix/store/rngxfbcnpk0n5v16msm7dhg609xfg5jp-byacc-20180609/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rngxfbcnpk0n5v16msm7dhg609xfg5jp-byacc-20180609/bin
patching script interpreter paths in /nix/store/rngxfbcnpk0n5v16msm7dhg609xfg5jp-byacc-20180609
checking for references to /build in /nix/store/rngxfbcnpk0n5v16msm7dhg609xfg5jp-byacc-20180609...
```
