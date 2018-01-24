From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cataclysm-dda{,-git}: fix share directory
Date: Wed, 24 Jan 2018 12:12:32 +0000
Message-ID: <34144.r91155062@nixpkgs.nixlore.dev>
In-Reply-To: <34144@nixpkgs.nixlore.dev>
References: <34144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34144#pullrequestreview-91155062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
                   LICENSE.txt -t /nix/store/pwm9vvgvx34d1y5w0dr7q7rbvlv9n222-cataclysm-dda-git-2017-12-09/share/cataclysm-dda/
mkdir -p /nix/store/pwm9vvgvx34d1y5w0dr7q7rbvlv9n222-cataclysm-dda-git-2017-12-09/share/locale
LOCALE_DIR=/nix/store/pwm9vvgvx34d1y5w0dr7q7rbvlv9n222-cataclysm-dda-git-2017-12-09/share/locale lang/compile_mo.sh all
post-installation fixup
strip is /nix/store/i1zz228nl3bljcbb83fq0rq7lr7nvv4y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pwm9vvgvx34d1y5w0dr7q7rbvlv9n222-cataclysm-dda-git-2017-12-09/bin
patching script interpreter paths in /nix/store/pwm9vvgvx34d1y5w0dr7q7rbvlv9n222-cataclysm-dda-git-2017-12-09
/nix/store/pwm9vvgvx34d1y5w0dr7q7rbvlv9n222-cataclysm-dda-git-2017-12-09/Applications/Cataclysm.app/Contents/MacOS/Cataclysm.sh: interpreter directive changed from "/bin/sh" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/sh"
/nix/store/ssbcgiqqmwaffwg1qs6idc4nm146h8nb-cataclysm-dda-0.C
/nix/store/pwm9vvgvx34d1y5w0dr7q7rbvlv9n222-cataclysm-dda-git-2017-12-09
```
