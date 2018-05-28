From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectral-cube: init at 0.4.2
Date: Mon, 28 May 2018 12:11:45 +0000
Message-ID: <41168.c392510685@nixpkgs.nixlore.dev>
In-Reply-To: <41168@nixpkgs.nixlore.dev>
References: <41168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41168#issuecomment-392510685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41168&attempt_id=31e49083-8da9-4fdf-982f-7ad35804c3fc)

Attempted: python3.pkgs.spectral-cube

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.spectral-cube, python2.pkgs.radio_cube, python3.pkgs.radio_cube

Partial log (click to expand)
```
Requirement already satisfied: radio-beam in /nix/store/5ymkwd33nz6m61f5r7a52qinvcyhb6dn-python3.6-radio_beam-0.2/lib/python3.6/site-packages (from spectral-cube==0.4.3) (0.2)
Requirement already satisfied: astropy in /nix/store/ign6q89hvrphxlwlj6z0q9sdlzacv1zp-python3.6-astropy-3.0.2/lib/python3.6/site-packages (from spectral-cube==0.4.3) (3.0.2)
Requirement already satisfied: numpy>=1.8.0 in /nix/store/5r08b4fpis5113xbfy0pzpgmw5ympj0m-python3.6-numpy-1.14.3/lib/python3.6/site-packages (from spectral-cube==0.4.3) (1.14.3)
Installing collected packages: spectral-cube
Successfully installed spectral-cube-0.4.3
/private/tmp/nix-build-python3.6-spectral-cube-0.4.3.drv-0/spectral-cube-0.4.3
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j271xr6i9wmcyzd71pw3wcln9i14mw3q-python3.6-spectral-cube-0.4.3/lib
patching script interpreter paths in /nix/store/j271xr6i9wmcyzd71pw3wcln9i14mw3q-python3.6-spectral-cube-0.4.3
```
