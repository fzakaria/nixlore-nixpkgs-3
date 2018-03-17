From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cifs-utils: 6.7 -> 6.8
Date: Sat, 17 Mar 2018 22:09:34 +0000
Message-ID: <37277.c373956533@nixpkgs.nixlore.dev>
In-Reply-To: <37277@nixpkgs.nixlore.dev>
References: <37277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37277#issuecomment-373956533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37277&attempt_id=d280d944-8408-41f1-88eb-ef28b4e9f5cf)

Attempted: cifs-utils

Partial log (click to expand)
```
shrinking /nix/store/karj3m1hsyjdlbzpv202mxn96zyc3gf1-cifs-utils-6.8/lib/security/pam_cifscreds.so
shrinking /nix/store/karj3m1hsyjdlbzpv202mxn96zyc3gf1-cifs-utils-6.8/sbin/mount.cifs
shrinking /nix/store/karj3m1hsyjdlbzpv202mxn96zyc3gf1-cifs-utils-6.8/sbin/cifs.upcall
shrinking /nix/store/karj3m1hsyjdlbzpv202mxn96zyc3gf1-cifs-utils-6.8/bin/cifscreds
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/karj3m1hsyjdlbzpv202mxn96zyc3gf1-cifs-utils-6.8/lib  /nix/store/karj3m1hsyjdlbzpv202mxn96zyc3gf1-cifs-utils-6.8/bin  /nix/store/karj3m1hsyjdlbzpv202mxn96zyc3gf1-cifs-utils-6.8/sbin
patching script interpreter paths in /nix/store/karj3m1hsyjdlbzpv202mxn96zyc3gf1-cifs-utils-6.8
checking for references to /build in /nix/store/karj3m1hsyjdlbzpv202mxn96zyc3gf1-cifs-utils-6.8...
moving /nix/store/karj3m1hsyjdlbzpv202mxn96zyc3gf1-cifs-utils-6.8/sbin/* to /nix/store/karj3m1hsyjdlbzpv202mxn96zyc3gf1-cifs-utils-6.8/bin
/nix/store/karj3m1hsyjdlbzpv202mxn96zyc3gf1-cifs-utils-6.8
```
