From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Thu, 12 Jul 2018 19:18:30 +0000
Message-ID: <40618.c404621591@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-404621591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40618&attempt_id=07846ac1-046c-4238-89eb-df235fe085b2)

Attempted: g4py

Partial log (click to expand)
```
[ 70%] Building CXX object source/processes/CMakeFiles/G4processes.dir/hadronic/models/particle_hp/src/G4ParticleHPFastLegendre_28.cc.o
[ 70%] Building CXX object source/processes/CMakeFiles/G4processes.dir/hadronic/models/particle_hp/src/G4ParticleHPFastLegendre_30.cc.o
[ 70%] Building CXX object source/processes/CMakeFiles/G4processes.dir/hadronic/models/particle_hp/src/G4ParticleHPField.cc.o
[ 70%] Building CXX object source/processes/CMakeFiles/G4processes.dir/hadronic/models/particle_hp/src/G4ParticleHPFieldPoint.cc.o
[ 70%] Building CXX object source/processes/CMakeFiles/G4processes.dir/hadronic/models/particle_hp/src/G4ParticleHPFinalState.cc.o
[ 70%] Building CXX object source/processes/CMakeFiles/G4processes.dir/hadronic/models/particle_hp/src/G4ParticleHPFission.cc.o
[ 70%] Building CXX object source/processes/CMakeFiles/G4processes.dir/hadronic/models/particle_hp/src/G4ParticleHPFissionBaseFS.cc.o
building of ‘/nix/store/xnj6xbv12pi6v6x2hbxld2r1ah4zv99r-geant4-10.4.1.drv’ timed out after 1800 seconds
cannot build derivation ‘/nix/store/qm377hy2mpjsazr66dpp0720d71l4hma-g4py-10.4.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/qm377hy2mpjsazr66dpp0720d71l4hma-g4py-10.4.1.drv’ failed
```
