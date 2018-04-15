From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.9.4 -> 1.9.5
Date: Sun, 15 Apr 2018 06:30:04 +0000
Message-ID: <38955.c381383621@nixpkgs.nixlore.dev>
In-Reply-To: <38955@nixpkgs.nixlore.dev>
References: <38955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38955#issuecomment-381383621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38955&attempt_id=82e4e972-ad4d-4172-9c3d-fab1a0c7c0e0)

Attempted: mutt

Partial log (click to expand)
```
shrinking /nix/store/r3cz4l47p3zki1a147k2fhm377fc89pz-mutt-1.9.5/bin/pgpring
shrinking /nix/store/r3cz4l47p3zki1a147k2fhm377fc89pz-mutt-1.9.5/bin/pgpewrap
gzipping man pages under /nix/store/r3cz4l47p3zki1a147k2fhm377fc89pz-mutt-1.9.5/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3cz4l47p3zki1a147k2fhm377fc89pz-mutt-1.9.5/bin 
patching script interpreter paths in /nix/store/r3cz4l47p3zki1a147k2fhm377fc89pz-mutt-1.9.5
/nix/store/r3cz4l47p3zki1a147k2fhm377fc89pz-mutt-1.9.5/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/r3cz4l47p3zki1a147k2fhm377fc89pz-mutt-1.9.5/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/r3cz4l47p3zki1a147k2fhm377fc89pz-mutt-1.9.5/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/r3cz4l47p3zki1a147k2fhm377fc89pz-mutt-1.9.5...
```
