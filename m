From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.8.0 -> 1.8.1
Date: Sat, 27 Oct 2018 13:18:07 +0000
Message-ID: <49246.c433619511@nixpkgs.nixlore.dev>
In-Reply-To: <49246@nixpkgs.nixlore.dev>
References: <49246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49246#issuecomment-433619511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49246&attempt_id=79c7ef05-ea62-46df-a1eb-f8a1406ddc58)

Attempted: unbound

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ax3lily131yjmzzgn5h4dv0ij3m302wl-unbound-1.8.1/lib  /nix/store/ax3lily131yjmzzgn5h4dv0ij3m302wl-unbound-1.8.1/bin
patching script interpreter paths in /nix/store/ax3lily131yjmzzgn5h4dv0ij3m302wl-unbound-1.8.1
/nix/store/ax3lily131yjmzzgn5h4dv0ij3m302wl-unbound-1.8.1/bin/unbound-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qs3vlzbq63fxil5k8v9hzd58q3gg9d50-unbound-1.8.1-lib/lib
patching script interpreter paths in /nix/store/qs3vlzbq63fxil5k8v9hzd58q3gg9d50-unbound-1.8.1-lib
gzipping man pages under /nix/store/5y3h0abpx9wr4p9kv5g9aqqzs99m07x2-unbound-1.8.1-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5y3h0abpx9wr4p9kv5g9aqqzs99m07x2-unbound-1.8.1-man
/nix/store/ax3lily131yjmzzgn5h4dv0ij3m302wl-unbound-1.8.1
```
