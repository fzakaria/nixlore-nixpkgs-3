From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miller: 5.3.0 -> 5.4.0
Date: Sat, 27 Oct 2018 11:17:16 +0000
Message-ID: <49239.c433611885@nixpkgs.nixlore.dev>
In-Reply-To: <49239@nixpkgs.nixlore.dev>
References: <49239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49239#issuecomment-433611885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49239&attempt_id=aef94e81-8626-4a0f-b290-7006442ba367)

Attempted: miller

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-miller-5.4.0.drv-0/source'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-miller-5.4.0.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-miller-5.4.0.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/45qfrflb0zzzblyah2kbza5mwcs2dh4r-miller-5.4.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/45qfrflb0zzzblyah2kbza5mwcs2dh4r-miller-5.4.0/bin
patching script interpreter paths in /nix/store/45qfrflb0zzzblyah2kbza5mwcs2dh4r-miller-5.4.0
```
