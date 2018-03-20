From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap_ng: 0.7.8 -> 0.7.9
Date: Tue, 20 Mar 2018 18:16:30 +0000
Message-ID: <37470.c374703395@nixpkgs.nixlore.dev>
In-Reply-To: <37470@nixpkgs.nixlore.dev>
References: <37470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37470#issuecomment-374703395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37470&attempt_id=2bcd7586-c650-41b8-9fcc-9c49cf983b53)

Attempted: libcap_ng

Partial log (click to expand)
```
shrinking /nix/store/3ag1ll9511ib1carix14h2y5hpalf9xq-libcap-ng-0.7.9/bin/filecap
shrinking /nix/store/3ag1ll9511ib1carix14h2y5hpalf9xq-libcap-ng-0.7.9/bin/pscap
shrinking /nix/store/3ag1ll9511ib1carix14h2y5hpalf9xq-libcap-ng-0.7.9/bin/netcap
/nix/store/3ag1ll9511ib1carix14h2y5hpalf9xq-libcap-ng-0.7.9
shrinking /nix/store/3ag1ll9511ib1carix14h2y5hpalf9xq-libcap-ng-0.7.9/lib/libcap-ng.so.0.0.0
gzipping man pages under /nix/store/3ag1ll9511ib1carix14h2y5hpalf9xq-libcap-ng-0.7.9/share/man/
strip is /nix/store/5x9nfqa9sxj1dr9z8ln8sy9q6mhkkcqs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ag1ll9511ib1carix14h2y5hpalf9xq-libcap-ng-0.7.9/lib  /nix/store/3ag1ll9511ib1carix14h2y5hpalf9xq-libcap-ng-0.7.9/bin
patching script interpreter paths in /nix/store/3ag1ll9511ib1carix14h2y5hpalf9xq-libcap-ng-0.7.9
checking for references to /tmp/nix-build-libcap-ng-0.7.9.drv-0 in /nix/store/3ag1ll9511ib1carix14h2y5hpalf9xq-libcap-ng-0.7.9...
```
