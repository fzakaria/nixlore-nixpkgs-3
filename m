From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdf2psf 1.175 -> 1.178
Date: Wed, 28 Feb 2018 05:49:22 +0000
Message-ID: <35889.c369129920@nixpkgs.nixlore.dev>
In-Reply-To: <35889@nixpkgs.nixlore.dev>
References: <35889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35889#issuecomment-369129920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35889&attempt_id=fc29ccca-48e8-4955-bd51-15b1fefc7a6f)

Partial log (click to expand)
```
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9w7lcbq7201jwdv31h68n8k4ydaqkrlz-bdf2psf-1.178
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9w7lcbq7201jwdv31h68n8k4ydaqkrlz-bdf2psf-1.178/bin
patching script interpreter paths in /nix/store/9w7lcbq7201jwdv31h68n8k4ydaqkrlz-bdf2psf-1.178
checking for references to /build in /nix/store/9w7lcbq7201jwdv31h68n8k4ydaqkrlz-bdf2psf-1.178...
/nix/store/9w7lcbq7201jwdv31h68n8k4ydaqkrlz-bdf2psf-1.178
```
