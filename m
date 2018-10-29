From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bb: add Darwin compatibility
Date: Mon, 29 Oct 2018 11:00:19 +0000
Message-ID: <49079.c433869443@nixpkgs.nixlore.dev>
In-Reply-To: <49079@nixpkgs.nixlore.dev>
References: <49079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49079#issuecomment-433869443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49079&attempt_id=3291979b-afaf-4afe-b3b1-200b3acf2777)

Attempted: bb

Partial log (click to expand)
```
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 ./bb2.s3m /nix/store/kmpxqlibkg4hgcckmibb12dka3xg4l4p-bb-1.3rc1/share/bb/bb2.s3m
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 ./bb3.s3m /nix/store/kmpxqlibkg4hgcckmibb12dka3xg4l4p-bb-1.3rc1/share/bb/bb3.s3m
make[1]: Leaving directory '/private/tmp/nix-build-bb-1.3rc1.drv-0/bb-1.3.0'
post-installation fixup
moving /nix/store/kmpxqlibkg4hgcckmibb12dka3xg4l4p-bb-1.3rc1/man to /nix/store/kmpxqlibkg4hgcckmibb12dka3xg4l4p-bb-1.3rc1/share/man
gzipping man pages under /nix/store/kmpxqlibkg4hgcckmibb12dka3xg4l4p-bb-1.3rc1/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kmpxqlibkg4hgcckmibb12dka3xg4l4p-bb-1.3rc1/bin
patching script interpreter paths in /nix/store/kmpxqlibkg4hgcckmibb12dka3xg4l4p-bb-1.3rc1
/nix/store/kmpxqlibkg4hgcckmibb12dka3xg4l4p-bb-1.3rc1
```
