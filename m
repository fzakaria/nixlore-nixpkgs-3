From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tesseract: split outputs
Date: Thu, 02 Aug 2018 08:58:55 +0000
Message-ID: <43973.c409857021@nixpkgs.nixlore.dev>
In-Reply-To: <43973@nixpkgs.nixlore.dev>
References: <43973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43973#issuecomment-409857021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43973&attempt_id=99a3a38f-daa5-441c-8b6c-0fa144125d3d)

Attempted: tesseract

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/nfhilb8q12rgrc2f71rx0lrrmhiqyb0m-tesseract-3.05.00-data
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/as0bssl8kr9dfhz3pkn2wh3q3ns3l1gr-tesseract-3.05.00-dev/lib
patching script interpreter paths in /nix/store/as0bssl8kr9dfhz3pkn2wh3q3ns3l1gr-tesseract-3.05.00-dev
gzipping man pages under /nix/store/gl9srm2n93x0l2fyaqkr6xsfq4x3f1gh-tesseract-3.05.00-man/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/gl9srm2n93x0l2fyaqkr6xsfq4x3f1gh-tesseract-3.05.00-man
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/a3gz8j0wj57ag7n1d3njhvfaivx75xci-tesseract-3.05.00
/nix/store/nm6m2azzq2kjh7yi8jz83iqf2my3rg6w-tesseract-3.05.00-bin
```
