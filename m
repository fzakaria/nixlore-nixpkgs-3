From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cataclysm-dda{,-git}: move common attributes to common.nix
Date: Thu, 02 Aug 2018 01:42:55 +0000
Message-ID: <43080.c409777926@nixpkgs.nixlore.dev>
In-Reply-To: <43080@nixpkgs.nixlore.dev>
References: <43080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43080#issuecomment-409777926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43080&attempt_id=c8640e87-a59f-47d0-9f0d-e0e62b304915)

Attempted: cataclysm-dda, cataclysm-dda-git

Partial log (click to expand)
```
install --mode=644 data/changelog.txt data/cataicon.ico data/fontdata.json \
                   LICENSE.txt -t /nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15/share/cataclysm-dda/
mkdir -p /nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15/share/locale
LOCALE_DIR=/nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15/share/locale lang/compile_mo.sh all
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15/bin
patching script interpreter paths in /nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15
/nix/store/wrm3yv55h2qppjyvhvb83qz6is7g6syc-cataclysm-dda-0.C
/nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15
```
