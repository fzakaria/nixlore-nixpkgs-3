From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] niftyreg: init at 1.3.9; niftyseg: init at 1.0.0
Date: Thu, 15 Nov 2018 22:51:00 +0000
Message-ID: <50434.c439219242@nixpkgs.nixlore.dev>
In-Reply-To: <50434@nixpkgs.nixlore.dev>
References: <50434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50434#issuecomment-439219242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50434&attempt_id=9a92f4b3-3f4f-489d-b73d-a9a8822e13ee)

Attempted: niftyreg, niftyseg

Partial log (click to expand)
```
shrinking /nix/store/qvzlambxgzqr0aq40hrybv3v465q054k-niftyseg-1.0/bin/seg_FillLesions
shrinking /nix/store/qvzlambxgzqr0aq40hrybv3v465q054k-niftyseg-1.0/bin/seg_LoAd
shrinking /nix/store/qvzlambxgzqr0aq40hrybv3v465q054k-niftyseg-1.0/bin/seg_stats
shrinking /nix/store/qvzlambxgzqr0aq40hrybv3v465q054k-niftyseg-1.0/bin/seg_PatchMatch
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qvzlambxgzqr0aq40hrybv3v465q054k-niftyseg-1.0/lib  /nix/store/qvzlambxgzqr0aq40hrybv3v465q054k-niftyseg-1.0/bin
patching script interpreter paths in /nix/store/qvzlambxgzqr0aq40hrybv3v465q054k-niftyseg-1.0
/nix/store/qvzlambxgzqr0aq40hrybv3v465q054k-niftyseg-1.0/bin/LoAd_brainonly.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qvzlambxgzqr0aq40hrybv3v465q054k-niftyseg-1.0...
error: build of '/nix/store/mr2h98w4xfvx2v900wc1cz6jf3bn8mlr-niftyreg-1.3.9.drv' failed
```
