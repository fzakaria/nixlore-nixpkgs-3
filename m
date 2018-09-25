From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update: linux_testing_bcachefs, dolphinEmuMaster, easyjson, quicktemplate, hydron
Date: Tue, 25 Sep 2018 18:38:10 +0000
Message-ID: <47335.c424454870@nixpkgs.nixlore.dev>
In-Reply-To: <47335@nixpkgs.nixlore.dev>
References: <47335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47335#issuecomment-424454870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47335&attempt_id=4f073b90-b4d1-4b88-b936-b77274906c17)

Attempted: easyjson, quicktemplate, hydron, dolphinEmuMaster

Partial log (click to expand)
```
shrinking /nix/store/sg841s8g60sgsjxpgdj7wd6s6ii806gv-hydron-unstable-2018-09-25-bin/bin/hydron
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sg841s8g60sgsjxpgdj7wd6s6ii806gv-hydron-unstable-2018-09-25-bin/bin
patching script interpreter paths in /nix/store/sg841s8g60sgsjxpgdj7wd6s6ii806gv-hydron-unstable-2018-09-25-bin
checking for references to /build in /nix/store/sg841s8g60sgsjxpgdj7wd6s6ii806gv-hydron-unstable-2018-09-25-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/cin4psc2awmz426wk5kz2as6r3x3g1zf-easyjson-unstable-2018-08-23-bin
/nix/store/95n6ll0d92dsykv734nbb1dnfhl7s51l-quicktemplate-unstable-2018-09-06-bin
/nix/store/sg841s8g60sgsjxpgdj7wd6s6ii806gv-hydron-unstable-2018-09-25-bin
/nix/store/ksv0gm336ak9cymj3xypd0cy7xpnh07s-dolphin-emu-2018-09-24
```
