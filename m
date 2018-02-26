From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: 2.5.11 -> 2.5.15
Date: Mon, 26 Feb 2018 11:19:04 +0000
Message-ID: <35663.c368468848@nixpkgs.nixlore.dev>
In-Reply-To: <35663@nixpkgs.nixlore.dev>
References: <35663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35663#issuecomment-368468848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35663&attempt_id=d61eb9ff-4578-4e2d-b3f4-c6c15b9100ea)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-gphoto2-2.5.15.drv-0/gphoto2-2.5.15'
make[1]: Leaving directory '/tmp/nix-build-gphoto2-2.5.15.drv-0/gphoto2-2.5.15'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nlhq4llzi6s7s914vbqfdf3hcxqh6blz-gphoto2-2.5.15
shrinking /nix/store/nlhq4llzi6s7s914vbqfdf3hcxqh6blz-gphoto2-2.5.15/bin/gphoto2
gzipping man pages under /nix/store/nlhq4llzi6s7s914vbqfdf3hcxqh6blz-gphoto2-2.5.15/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nlhq4llzi6s7s914vbqfdf3hcxqh6blz-gphoto2-2.5.15/bin 
patching script interpreter paths in /nix/store/nlhq4llzi6s7s914vbqfdf3hcxqh6blz-gphoto2-2.5.15
checking for references to /tmp/nix-build-gphoto2-2.5.15.drv-0 in /nix/store/nlhq4llzi6s7s914vbqfdf3hcxqh6blz-gphoto2-2.5.15...
```
