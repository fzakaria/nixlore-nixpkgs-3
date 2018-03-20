From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jags: 4.1.0 -> 4.3.0
Date: Tue, 20 Mar 2018 15:02:06 +0000
Message-ID: <37454.c374630658@nixpkgs.nixlore.dev>
In-Reply-To: <37454@nixpkgs.nixlore.dev>
References: <37454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37454#issuecomment-374630658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37454&attempt_id=9df2a562-60e5-414c-9b3b-681a75a7fbfa)

Attempted: jags

Partial log (click to expand)
```
shrinking /nix/store/1isri3wprsz2ix385xva7cdx8972lfms-JAGS-4.3.0/lib/JAGS/modules-4/basemod.so
shrinking /nix/store/1isri3wprsz2ix385xva7cdx8972lfms-JAGS-4.3.0/lib/libjrmath.so.0.0.0
shrinking /nix/store/1isri3wprsz2ix385xva7cdx8972lfms-JAGS-4.3.0/lib/libjags.so.4.0.3
gzipping man pages under /nix/store/1isri3wprsz2ix385xva7cdx8972lfms-JAGS-4.3.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1isri3wprsz2ix385xva7cdx8972lfms-JAGS-4.3.0/lib  /nix/store/1isri3wprsz2ix385xva7cdx8972lfms-JAGS-4.3.0/libexec  /nix/store/1isri3wprsz2ix385xva7cdx8972lfms-JAGS-4.3.0/bin
patching script interpreter paths in /nix/store/1isri3wprsz2ix385xva7cdx8972lfms-JAGS-4.3.0
/nix/store/1isri3wprsz2ix385xva7cdx8972lfms-JAGS-4.3.0/bin/jags: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/1isri3wprsz2ix385xva7cdx8972lfms-JAGS-4.3.0...
/nix/store/1isri3wprsz2ix385xva7cdx8972lfms-JAGS-4.3.0
```
