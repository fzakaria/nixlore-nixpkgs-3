From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libp11: 0.4.7 -> 0.4.9
Date: Mon, 19 Nov 2018 11:19:37 +0000
Message-ID: <50706.c439859287@nixpkgs.nixlore.dev>
In-Reply-To: <50706@nixpkgs.nixlore.dev>
References: <50706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50706#issuecomment-439859287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50706&attempt_id=b7d20a3a-b61b-4128-9e1d-70ca3e8d61fd)

Attempted: libp11

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libp11-0.4.9.drv-0/source'
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/8jwbdrl5ajsy2xa9gjpibrpvdjrbryqp-libp11-0.4.9/nix/store/8jwbdrl5ajsy2xa9gjpibrpvdjrbryqp-libp11-0.4.9/share/doc/libp11'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 NEWS '/nix/store/8jwbdrl5ajsy2xa9gjpibrpvdjrbryqp-libp11-0.4.9/nix/store/8jwbdrl5ajsy2xa9gjpibrpvdjrbryqp-libp11-0.4.9/share/doc/libp11'
make[2]: Leaving directory '/private/tmp/nix-build-libp11-0.4.9.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-libp11-0.4.9.drv-0/source'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/8jwbdrl5ajsy2xa9gjpibrpvdjrbryqp-libp11-0.4.9
/nix/store/8jwbdrl5ajsy2xa9gjpibrpvdjrbryqp-libp11-0.4.9
```
