From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: fix build on darwin
Date: Sat, 03 Nov 2018 15:48:19 +0000
Message-ID: <49694.c435597814@nixpkgs.nixlore.dev>
In-Reply-To: <49694@nixpkgs.nixlore.dev>
References: <49694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49694#issuecomment-435597814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49694&attempt_id=1b181334-79ce-4fc4-a9fc-46de70959501)

Attempted: alacritty

Partial log (click to expand)
```
Created 'Alacritty.app' in 'target/release/osx'
installing
post-installation fixup
gzipping man pages under /nix/store/lmv2l5smgkc3c1rwrgsl23hr69vv4dji-alacritty-unstable-0.2.1/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lmv2l5smgkc3c1rwrgsl23hr69vv4dji-alacritty-unstable-0.2.1/bin
patching script interpreter paths in /nix/store/lmv2l5smgkc3c1rwrgsl23hr69vv4dji-alacritty-unstable-0.2.1
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/yph1xg8ky29k3g3b0wmsw39xfk9xy7xk-alacritty-unstable-0.2.1-terminfo
/nix/store/lmv2l5smgkc3c1rwrgsl23hr69vv4dji-alacritty-unstable-0.2.1
```
