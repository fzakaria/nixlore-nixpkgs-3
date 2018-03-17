From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jags: 4.1.0 -> 4.3.0
Date: Sat, 17 Mar 2018 07:30:05 +0000
Message-ID: <37224.c373900879@nixpkgs.nixlore.dev>
In-Reply-To: <37224@nixpkgs.nixlore.dev>
References: <37224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37224#issuecomment-373900879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37224&attempt_id=b48ecc2d-c5c1-4aed-a458-5c2de180ceb0)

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
