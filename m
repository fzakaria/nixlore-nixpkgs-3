From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ott: 0.27 -> 0.28
Date: Thu, 26 Apr 2018 08:11:36 +0000
Message-ID: <39529.c384552681@nixpkgs.nixlore.dev>
In-Reply-To: <39529@nixpkgs.nixlore.dev>
References: <39529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39529#issuecomment-384552681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39529&attempt_id=a2d61c78-2f72-4405-9fd8-3b5e859bc4d6)

Attempted: ott

Partial log (click to expand)
```
ln -s -f ott.opt ott
make[2]: Leaving directory '/private/tmp/nix-build-ott-0.28.drv-0/source/src'
cp ./ott ../bin/ott
make[1]: Leaving directory '/private/tmp/nix-build-ott-0.28.drv-0/source/src'
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k6b01d3ph1n1jgsh1f83n0a6xdjh4f7z-ott-0.28/bin
patching script interpreter paths in /nix/store/k6b01d3ph1n1jgsh1f83n0a6xdjh4f7z-ott-0.28
/nix/store/k6b01d3ph1n1jgsh1f83n0a6xdjh4f7z-ott-0.28
```
