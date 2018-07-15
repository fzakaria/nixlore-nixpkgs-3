From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cataclysm dda 2018-07-15
Date: Sun, 15 Jul 2018 20:55:39 +0000
Message-ID: <43578.c405117665@nixpkgs.nixlore.dev>
In-Reply-To: <43578@nixpkgs.nixlore.dev>
References: <43578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43578#issuecomment-405117665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43578&attempt_id=dce51420-8667-40f6-b730-d2289c5d3abb)

Attempted: cataclysm-dda-git

Partial log (click to expand)
```
install --mode=644 data/changelog.txt data/cataicon.ico data/fontdata.json \
                   LICENSE.txt -t /nix/store/fyv2gk95zm21jfjrmlgk1g1yr852rd85-cataclysm-dda-git-2018-07-15/share/cataclysm-dda/
mkdir -p /nix/store/fyv2gk95zm21jfjrmlgk1g1yr852rd85-cataclysm-dda-git-2018-07-15/share/locale
LOCALE_DIR=/nix/store/fyv2gk95zm21jfjrmlgk1g1yr852rd85-cataclysm-dda-git-2018-07-15/share/locale lang/compile_mo.sh all
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fyv2gk95zm21jfjrmlgk1g1yr852rd85-cataclysm-dda-git-2018-07-15/bin
patching script interpreter paths in /nix/store/fyv2gk95zm21jfjrmlgk1g1yr852rd85-cataclysm-dda-git-2018-07-15
/nix/store/fyv2gk95zm21jfjrmlgk1g1yr852rd85-cataclysm-dda-git-2018-07-15/Applications/Cataclysm.app/Contents/MacOS/Cataclysm.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/fyv2gk95zm21jfjrmlgk1g1yr852rd85-cataclysm-dda-git-2018-07-15
```
