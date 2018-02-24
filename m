From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwm-ng: fix build error with gcc7
Date: Sat, 24 Feb 2018 08:56:22 +0000
Message-ID: <35431.c368212875@nixpkgs.nixlore.dev>
In-Reply-To: <35431@nixpkgs.nixlore.dev>
References: <35431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35431#issuecomment-368212875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35431&attempt_id=8784cf5c-d6ac-4488-8255-fc890530bd46)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/bwm-ng-0.6.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lr72cdrvhjbchdp4jxhg980vfws9z9sg-bwm-ng-0.6.1
shrinking /nix/store/lr72cdrvhjbchdp4jxhg980vfws9z9sg-bwm-ng-0.6.1/bin/bwm-ng
gzipping man pages under /nix/store/lr72cdrvhjbchdp4jxhg980vfws9z9sg-bwm-ng-0.6.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lr72cdrvhjbchdp4jxhg980vfws9z9sg-bwm-ng-0.6.1/bin
patching script interpreter paths in /nix/store/lr72cdrvhjbchdp4jxhg980vfws9z9sg-bwm-ng-0.6.1
checking for references to /build in /nix/store/lr72cdrvhjbchdp4jxhg980vfws9z9sg-bwm-ng-0.6.1...
/nix/store/lr72cdrvhjbchdp4jxhg980vfws9z9sg-bwm-ng-0.6.1
```
