From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aircrack-ng: 1.2-rc4 -> 1.2
Date: Wed, 16 May 2018 12:53:36 +0000
Message-ID: <40590.c389507682@nixpkgs.nixlore.dev>
In-Reply-To: <40590@nixpkgs.nixlore.dev>
References: <40590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40590#issuecomment-389507682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40590&attempt_id=67394fdb-96f2-4b00-9789-dcd5e6982814)

Attempted: aircrack-ng

Partial log (click to expand)
```
shrinking /nix/store/ixh5xx9b227m1yig7xsg57y0fzxj49jv-aircrack-ng-1.2/sbin/airbase-ng
gzipping man pages under /nix/store/ixh5xx9b227m1yig7xsg57y0fzxj49jv-aircrack-ng-1.2/share/man/
/nix/store/ixh5xx9b227m1yig7xsg57y0fzxj49jv-aircrack-ng-1.2
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ixh5xx9b227m1yig7xsg57y0fzxj49jv-aircrack-ng-1.2/libexec  /nix/store/ixh5xx9b227m1yig7xsg57y0fzxj49jv-aircrack-ng-1.2/bin  /nix/store/ixh5xx9b227m1yig7xsg57y0fzxj49jv-aircrack-ng-1.2/sbin
patching script interpreter paths in /nix/store/ixh5xx9b227m1yig7xsg57y0fzxj49jv-aircrack-ng-1.2
/nix/store/ixh5xx9b227m1yig7xsg57y0fzxj49jv-aircrack-ng-1.2/sbin/airmon-ng: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/ixh5xx9b227m1yig7xsg57y0fzxj49jv-aircrack-ng-1.2/sbin/airodump-ng-oui-update: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ixh5xx9b227m1yig7xsg57y0fzxj49jv-aircrack-ng-1.2...
moving /nix/store/ixh5xx9b227m1yig7xsg57y0fzxj49jv-aircrack-ng-1.2/sbin/* to /nix/store/ixh5xx9b227m1yig7xsg57y0fzxj49jv-aircrack-ng-1.2/bin
```
