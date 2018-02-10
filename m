From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] move texstudio from qt4 to qt5
Date: Sat, 10 Feb 2018 20:09:59 +0000
Message-ID: <34794.c364687023@nixpkgs.nixlore.dev>
In-Reply-To: <34794@nixpkgs.nixlore.dev>
References: <34794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34794#issuecomment-364687023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34794&attempt_id=13b597dc-18f5-4632-ad08-5a25805e9b6b)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/15jm8p17wcjhwhcjw6ma8b68fhks1nl3-texstudio-2.12.6
shrinking /nix/store/15jm8p17wcjhwhcjw6ma8b68fhks1nl3-texstudio-2.12.6/bin/texstudio
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/15jm8p17wcjhwhcjw6ma8b68fhks1nl3-texstudio-2.12.6/bin 
patching script interpreter paths in /nix/store/15jm8p17wcjhwhcjw6ma8b68fhks1nl3-texstudio-2.12.6
checking for references to /tmp/nix-build-texstudio-2.12.6.drv-0 in /nix/store/15jm8p17wcjhwhcjw6ma8b68fhks1nl3-texstudio-2.12.6...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/15jm8p17wcjhwhcjw6ma8b68fhks1nl3-texstudio-2.12.6
```
