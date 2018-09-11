From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdsh: set default module to ssh, remove obsolete fixes
Date: Tue, 11 Sep 2018 15:50:43 +0000
Message-ID: <46528.c420322681@nixpkgs.nixlore.dev>
In-Reply-To: <46528@nixpkgs.nixlore.dev>
References: <46528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46528#issuecomment-420322681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46528&attempt_id=a042e614-2178-42f2-ba55-9a7162a51809)

Attempted: pdsh

Partial log (click to expand)
```
shrinking /nix/store/adf3mbwf244s9lp5lx0n6xakvbhnkm2g-pdsh-2.33/lib/pdsh/sshcmd.so
shrinking /nix/store/adf3mbwf244s9lp5lx0n6xakvbhnkm2g-pdsh-2.33/lib/pdsh/machines.so
shrinking /nix/store/adf3mbwf244s9lp5lx0n6xakvbhnkm2g-pdsh-2.33/lib/pdsh/execcmd.so
shrinking /nix/store/adf3mbwf244s9lp5lx0n6xakvbhnkm2g-pdsh-2.33/lib/pdsh/dshgroup.so
gzipping man pages under /nix/store/adf3mbwf244s9lp5lx0n6xakvbhnkm2g-pdsh-2.33/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/adf3mbwf244s9lp5lx0n6xakvbhnkm2g-pdsh-2.33/lib  /nix/store/adf3mbwf244s9lp5lx0n6xakvbhnkm2g-pdsh-2.33/bin
patching script interpreter paths in /nix/store/adf3mbwf244s9lp5lx0n6xakvbhnkm2g-pdsh-2.33
/nix/store/adf3mbwf244s9lp5lx0n6xakvbhnkm2g-pdsh-2.33/bin/dshbak: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/adf3mbwf244s9lp5lx0n6xakvbhnkm2g-pdsh-2.33...
```
