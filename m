From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] MINC ecosystem
Date: Tue, 10 Apr 2018 07:35:42 +0000
Message-ID: <38664.c380004001@nixpkgs.nixlore.dev>
In-Reply-To: <38664@nixpkgs.nixlore.dev>
References: <38664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38664#issuecomment-380004001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38664&attempt_id=ea1239ac-a7ec-43d3-99d9-3f4774990679)

Attempted: ezminc, minc_tools, mni_autoreg, arguments, bicpl, libminc, ants, EBTKS, c3d, elastix, perlPackages.TextFormat, oobicpl, minc_widgets, perlPackages.MNI-Perllib, itk, n3, inormalize

Partial log (click to expand)
```
/nix/store/f13ljhg32x9zna76pbvniiixpvklh3kh-mni_autoreg-2017-09-22/bin/autocrop: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/f13ljhg32x9zna76pbvniiixpvklh3kh-mni_autoreg-2017-09-22/bin/make_model: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/f13ljhg32x9zna76pbvniiixpvklh3kh-mni_autoreg-2017-09-22/bin/mritoself: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/f13ljhg32x9zna76pbvniiixpvklh3kh-mni_autoreg-2017-09-22/bin/mritotal: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-mni_autoreg-2017-09-22.drv-0 in /nix/store/f13ljhg32x9zna76pbvniiixpvklh3kh-mni_autoreg-2017-09-22...
/nix/store/f13ljhg32x9zna76pbvniiixpvklh3kh-mni_autoreg-2017-09-22/bin/autocrop
/nix/store/f13ljhg32x9zna76pbvniiixpvklh3kh-mni_autoreg-2017-09-22/bin/mritoself
/nix/store/f13ljhg32x9zna76pbvniiixpvklh3kh-mni_autoreg-2017-09-22/bin/mritotal
/nix/store/f13ljhg32x9zna76pbvniiixpvklh3kh-mni_autoreg-2017-09-22/bin/xfmtool
error: build of ‘/nix/store/h4i19z6bs65dg7y5aqvs5qfiswwgmx3n-elastix-4.8.drv’, ‘/nix/store/kaslwi6v2i2g2wbsqqpf46q33yw7dsx4-c3d-1.1.0.drv’ failed
```
