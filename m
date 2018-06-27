From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Wed, 27 Jun 2018 20:01:56 +0000
Message-ID: <42669.c400810684@nixpkgs.nixlore.dev>
In-Reply-To: <42669@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#issuecomment-400810684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42669&attempt_id=ed697a88-7580-432c-a48a-58d619e554f9)

Attempted: xcbuild

Partial log (click to expand)
```
building '/nix/store/h9kz2xgz2y3bb1bz355m7wgfj3pna2p6-MacOSX.platform.drv'...
building '/nix/store/vp9kiynxbhlrfr94xlr9zydrfkycdgbf-xcbuild-wrapper-0.1.2-pre.drv'...
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ib31pwkvwykhybg2rc235ha6jix4irw-xcbuild-wrapper-0.1.2-pre
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ib31pwkvwykhybg2rc235ha6jix4irw-xcbuild-wrapper-0.1.2-pre/bin
patching script interpreter paths in /nix/store/5ib31pwkvwykhybg2rc235ha6jix4irw-xcbuild-wrapper-0.1.2-pre
checking for references to /build in /nix/store/5ib31pwkvwykhybg2rc235ha6jix4irw-xcbuild-wrapper-0.1.2-pre...
/nix/store/5ib31pwkvwykhybg2rc235ha6jix4irw-xcbuild-wrapper-0.1.2-pre
```
