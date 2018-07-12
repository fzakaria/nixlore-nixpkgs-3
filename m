From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Thu, 12 Jul 2018 19:49:32 +0000
Message-ID: <40618.c404629865@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-404629865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40618&attempt_id=8b39a01e-fdd0-41a0-91a1-e046fe6f09ee)

Attempted: g4py

Partial log (click to expand)
```
-- Installing: /nix/store/n0lvqr1096n302wgk8b8q74jp82zwkj4-geant4-10.4.1/include/Geant4/G4WentzelVIRelModel.hh
-- Installing: /nix/store/n0lvqr1096n302wgk8b8q74jp82zwkj4-geant4-10.4.1/include/Geant4/G4WentzelVIRelXSection.hh
-- Installing: /nix/store/n0lvqr1096n302wgk8b8q74jp82zwkj4-geant4-10.4.1/include/Geant4/G4XrayRayleighModel.hh
-- Installing: /nix/store/n0lvqr1096n302wgk8b8q74jp82zwkj4-geant4-10.4.1/include/Geant4/G4alphaIonisation.hh
-- Installing: /nix/store/n0lvqr1096n302wgk8b8q74jp82zwkj4-geant4-10.4.1/include/Geant4/G4eBremsstrahlung.hh
-- Installing: /nix/store/n0lvqr1096n302wgk8b8q74jp82zwkj4-geant4-10.4.1/include/Geant4/G4eBremParametrizedModel.hh
-- Installing: /nix/store/n0lvqr1096n302wgk8b8q74jp82zwkj4-geant4-10.4.1/include/Geant4/G4eBremsstrahlungRelModel.hh
building of '/nix/store/p6y09mk33swn1cb6ag1s45ljxkmcg1bl-geant4-10.4.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/51yqpaaxbisl1q764dfdyqzcmkgqkdn3-g4py-10.4.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/51yqpaaxbisl1q764dfdyqzcmkgqkdn3-g4py-10.4.1.drv' failed
```
