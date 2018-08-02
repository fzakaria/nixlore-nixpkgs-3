From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda-git: fix desktop launcher installation
Date: Thu, 02 Aug 2018 18:25:23 +0000
Message-ID: <44364.c410023034@nixpkgs.nixlore.dev>
In-Reply-To: <44364@nixpkgs.nixlore.dev>
References: <44364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44364#issuecomment-410023034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44364&attempt_id=804030ba-1a41-4ea7-a557-4f3b55f5aca9)

Attempted: cataclysm-dda-git

Partial log (click to expand)
```
install --mode=644 lua/class_definitions.lua /nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15/share/cataclysm-dda//lua
install --mode=644 data/changelog.txt data/cataicon.ico data/fontdata.json \
                   LICENSE.txt -t /nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15/share/cataclysm-dda/
mkdir -p /nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15/share/locale
LOCALE_DIR=/nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15/share/locale lang/compile_mo.sh all
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15/bin
patching script interpreter paths in /nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15
/nix/store/l82vhnzc8na7h2abkjcfpmfr2cmdyyiy-cataclysm-dda-git-2018-07-15
```
