From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Mon, 27 Aug 2018 21:24:10 +0000
Message-ID: <45682.c416373743@nixpkgs.nixlore.dev>
In-Reply-To: <45682@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#issuecomment-416373743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45682&attempt_id=cfdc88cc-7e5d-4caa-9950-2f60034300e6)

Attempted: opencolorio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/zhn7afrn7ivwsnfgl9svnv8zxh7vw3gk-opencolorio-1.1.0-bin/bin
patching script interpreter paths in /nix/store/zhn7afrn7ivwsnfgl9svnv8zxh7vw3gk-opencolorio-1.1.0-bin
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zf3d757ywd24a3nwssnqw87xwq38yd39-opencolorio-1.1.0/lib
patching script interpreter paths in /nix/store/zf3d757ywd24a3nwssnqw87xwq38yd39-opencolorio-1.1.0
/nix/store/zf3d757ywd24a3nwssnqw87xwq38yd39-opencolorio-1.1.0/share/ocio/setup_ocio.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k6rlfnfp7pbxcgp3n3s1jkms69pdv6x5-opencolorio-1.1.0-dev/lib
patching script interpreter paths in /nix/store/k6rlfnfp7pbxcgp3n3s1jkms69pdv6x5-opencolorio-1.1.0-dev
/nix/store/zhn7afrn7ivwsnfgl9svnv8zxh7vw3gk-opencolorio-1.1.0-bin
```
