From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] MINC ecosystem
Date: Tue, 10 Apr 2018 07:36:36 +0000
Message-ID: <38664.c380004213@nixpkgs.nixlore.dev>
In-Reply-To: <38664@nixpkgs.nixlore.dev>
References: <38664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38664#issuecomment-380004213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38664&attempt_id=3e407212-5a5a-4514-b1cd-644da017e51a)

Attempted: ezminc, minc_tools, mni_autoreg, arguments, bicpl, libminc, ants, EBTKS, c3d, elastix, perlPackages.TextFormat, oobicpl, minc_widgets, perlPackages.MNI-Perllib, itk, n3, inormalize

Partial log (click to expand)
```
/nix/store/qs64w7d22mjkprdl8k8lq89lxrwd6jfz-ANTs-2.2.0/bin/.antsJointLabelFusion.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qs64w7d22mjkprdl8k8lq89lxrwd6jfz-ANTs-2.2.0/bin/.antsIntroduction.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qs64w7d22mjkprdl8k8lq89lxrwd6jfz-ANTs-2.2.0/bin/.antsIntermodalityIntrasubject.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qs64w7d22mjkprdl8k8lq89lxrwd6jfz-ANTs-2.2.0/bin/.antsCorticalThickness.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qs64w7d22mjkprdl8k8lq89lxrwd6jfz-ANTs-2.2.0/bin/.antsBrainExtraction.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qs64w7d22mjkprdl8k8lq89lxrwd6jfz-ANTs-2.2.0/bin/.antsAtroposN4.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qs64w7d22mjkprdl8k8lq89lxrwd6jfz-ANTs-2.2.0/bin/.antsASLProcessing.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qs64w7d22mjkprdl8k8lq89lxrwd6jfz-ANTs-2.2.0/bin/.ANTSpexec.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/qs64w7d22mjkprdl8k8lq89lxrwd6jfz-ANTs-2.2.0...
[31;1merror:[0m build of '/nix/store/brzh468q8rdkmr5rg2wz7w67blwmpjha-elastix-4.8.drv', '/nix/store/jhrsdjl8bil6j7p7k5vp2m2lq78r8sz5-c3d-1.1.0.drv' failed
```
