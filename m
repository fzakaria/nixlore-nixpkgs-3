From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: add support for airspy and limesdr
Date: Wed, 24 Oct 2018 19:56:35 +0000
Message-ID: <49076.c432805839@nixpkgs.nixlore.dev>
In-Reply-To: <49076@nixpkgs.nixlore.dev>
References: <49076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49076#issuecomment-432805839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49076&attempt_id=99a2b68f-0111-4110-b875-8ff927025873)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/x8qxlysarnd6jag0vw7985h1hl42ds80-urh-2.4.0/lib/python3.6/site-packages/urh/dev/native/lib/limesdr.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/x8qxlysarnd6jag0vw7985h1hl42ds80-urh-2.4.0/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x8qxlysarnd6jag0vw7985h1hl42ds80-urh-2.4.0/lib  /nix/store/x8qxlysarnd6jag0vw7985h1hl42ds80-urh-2.4.0/bin
patching script interpreter paths in /nix/store/x8qxlysarnd6jag0vw7985h1hl42ds80-urh-2.4.0
checking for references to /build in /nix/store/x8qxlysarnd6jag0vw7985h1hl42ds80-urh-2.4.0...
wrapping `/nix/store/x8qxlysarnd6jag0vw7985h1hl42ds80-urh-2.4.0/bin/urh_cli'...
wrapping `/nix/store/x8qxlysarnd6jag0vw7985h1hl42ds80-urh-2.4.0/bin/urh'...
postPatchMkspecs
/nix/store/x8qxlysarnd6jag0vw7985h1hl42ds80-urh-2.4.0
```
