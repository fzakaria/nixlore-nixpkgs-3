From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix efivar cross compilation
Date: Wed, 28 Nov 2018 13:33:54 +0000
Message-ID: <51175.c442448026@nixpkgs.nixlore.dev>
In-Reply-To: <51175@nixpkgs.nixlore.dev>
References: <51175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51175#issuecomment-442448026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51175&attempt_id=b5c8e93a-0991-494c-868e-b42086e9746c)

Attempted: efivar

Partial log (click to expand)
```
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c21y9zad6975rpbmdjq0ii2rnf7alq9n-efivar-36-dev/lib
patching script interpreter paths in /nix/store/c21y9zad6975rpbmdjq0ii2rnf7alq9n-efivar-36-dev
checking for references to /build in /nix/store/c21y9zad6975rpbmdjq0ii2rnf7alq9n-efivar-36-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/8rbims328shy7c2a0hfsd1d4gig45n6f-efivar-36-man
gzipping man pages under /nix/store/8rbims328shy7c2a0hfsd1d4gig45n6f-efivar-36-man/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8rbims328shy7c2a0hfsd1d4gig45n6f-efivar-36-man
checking for references to /build in /nix/store/8rbims328shy7c2a0hfsd1d4gig45n6f-efivar-36-man...
/nix/store/3b488kh5i63l1hywnv3nmr8k05bwx4jm-efivar-36-bin
```
