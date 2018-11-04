From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phototonic: 1.7.1 -> 2.1
Date: Sun, 04 Nov 2018 15:26:26 +0000
Message-ID: <49751.c435678742@nixpkgs.nixlore.dev>
In-Reply-To: <49751@nixpkgs.nixlore.dev>
References: <49751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49751#issuecomment-435678742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49751&attempt_id=5dd31b85-0ea3-4ecb-bfaf-5d234e121e75)

Attempted: phototonic

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ji2zxv1ba0w979wvwgam5kpqmvisv078-phototonic-2.1
shrinking /nix/store/ji2zxv1ba0w979wvwgam5kpqmvisv078-phototonic-2.1/bin/phototonic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ji2zxv1ba0w979wvwgam5kpqmvisv078-phototonic-2.1/bin
patching script interpreter paths in /nix/store/ji2zxv1ba0w979wvwgam5kpqmvisv078-phototonic-2.1
checking for references to /build in /nix/store/ji2zxv1ba0w979wvwgam5kpqmvisv078-phototonic-2.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/ji2zxv1ba0w979wvwgam5kpqmvisv078-phototonic-2.1
```
