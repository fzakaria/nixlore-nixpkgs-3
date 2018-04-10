From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] MINC ecosystem
Date: Tue, 10 Apr 2018 07:22:54 +0000
Message-ID: <38664.c380000673@nixpkgs.nixlore.dev>
In-Reply-To: <38664@nixpkgs.nixlore.dev>
References: <38664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38664#issuecomment-380000673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38664&attempt_id=3e9d9fc4-b1d8-4f6f-96b6-68f137656453)

Attempted: arguments, ants, c3d, perlPackages.TextFormat, perlPackages.MNI-Perllib, itk

The following builds were skipped because they don't evaluate on x86_64-darwin: ezminc, minc_tools, mni_autoreg, bicpl, libminc, EBTKS, elastix, oobicpl, minc_widgets, n3, inormalize

Partial log (click to expand)
```
/nix/store/dv674n45agkisvr2dczn3d12xr0h6aji-ANTs-2.2.0/bin/.antsIntermodalityIntrasubject.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/dv674n45agkisvr2dczn3d12xr0h6aji-ANTs-2.2.0/bin/.antsIntroduction.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/dv674n45agkisvr2dczn3d12xr0h6aji-ANTs-2.2.0/bin/.antsJointLabelFusion.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/dv674n45agkisvr2dczn3d12xr0h6aji-ANTs-2.2.0/bin/.antsLongitudinalCorticalThickness.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/dv674n45agkisvr2dczn3d12xr0h6aji-ANTs-2.2.0/bin/.antsMultivariateTemplateConstruction.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/dv674n45agkisvr2dczn3d12xr0h6aji-ANTs-2.2.0/bin/.antsMultivariateTemplateConstruction2.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/dv674n45agkisvr2dczn3d12xr0h6aji-ANTs-2.2.0/bin/.ANTSpexec.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/dv674n45agkisvr2dczn3d12xr0h6aji-ANTs-2.2.0/bin/.antsRegistrationSyN.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/dv674n45agkisvr2dczn3d12xr0h6aji-ANTs-2.2.0/bin/.antsRegistrationSyNQuick.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
[31;1merror:[0m build of '/nix/store/4z2xjx9wfla3v6pyz46043gfg3ziqjsl-c3d-1.1.0.drv' failed
```
