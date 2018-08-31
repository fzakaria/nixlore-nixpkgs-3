From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Fri, 31 Aug 2018 06:14:52 +0000
Message-ID: <45682.c417563113@nixpkgs.nixlore.dev>
In-Reply-To: <45682@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#issuecomment-417563113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45682&attempt_id=30e48be0-610f-4db8-8e9b-6fb1c19de90f)

Attempted: opencolorio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/9kxgnqcr9vrzwcg2k0xi17bp8kvyjiis-opencolorio-1.1.0-bin/bin
patching script interpreter paths in /nix/store/9kxgnqcr9vrzwcg2k0xi17bp8kvyjiis-opencolorio-1.1.0-bin
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7kq99jqq0q8m8y1ky0fqpcxjzgqczhn-opencolorio-1.1.0/lib
patching script interpreter paths in /nix/store/b7kq99jqq0q8m8y1ky0fqpcxjzgqczhn-opencolorio-1.1.0
/nix/store/b7kq99jqq0q8m8y1ky0fqpcxjzgqczhn-opencolorio-1.1.0/share/ocio/setup_ocio.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rxwvx19nwlplp34aijz43p6j7d71iarr-opencolorio-1.1.0-dev/lib
patching script interpreter paths in /nix/store/rxwvx19nwlplp34aijz43p6j7d71iarr-opencolorio-1.1.0-dev
/nix/store/9kxgnqcr9vrzwcg2k0xi17bp8kvyjiis-opencolorio-1.1.0-bin
```
