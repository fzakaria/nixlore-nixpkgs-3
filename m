From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] niftyreg: init at 1.3.9; niftyseg: init at 1.0.0
Date: Thu, 15 Nov 2018 22:51:43 +0000
Message-ID: <50434.c439219414@nixpkgs.nixlore.dev>
In-Reply-To: <50434@nixpkgs.nixlore.dev>
References: <50434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50434#issuecomment-439219414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50434&attempt_id=08dd339e-a220-4f0c-b9fc-793641afba29)

Attempted: niftyreg, niftyseg

Partial log (click to expand)
```
shrinking /nix/store/gpfn0yvkamy55ar79fbc7k0ipj4wx4r7-niftyseg-1.0/bin/seg_stats
shrinking /nix/store/gpfn0yvkamy55ar79fbc7k0ipj4wx4r7-niftyseg-1.0/bin/seg_LabFusion
shrinking /nix/store/gpfn0yvkamy55ar79fbc7k0ipj4wx4r7-niftyseg-1.0/bin/seg_PatchMatch
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gpfn0yvkamy55ar79fbc7k0ipj4wx4r7-niftyseg-1.0/lib  /nix/store/gpfn0yvkamy55ar79fbc7k0ipj4wx4r7-niftyseg-1.0/bin
patching script interpreter paths in /nix/store/gpfn0yvkamy55ar79fbc7k0ipj4wx4r7-niftyseg-1.0
/nix/store/gpfn0yvkamy55ar79fbc7k0ipj4wx4r7-niftyseg-1.0/bin/LoAd_brainonly.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/gpfn0yvkamy55ar79fbc7k0ipj4wx4r7-niftyseg-1.0...
/nix/store/6fl6vm7rn2shjk9ddx5flsy9zypbgbf1-niftyreg-1.3.9
/nix/store/gpfn0yvkamy55ar79fbc7k0ipj4wx4r7-niftyseg-1.0
```
