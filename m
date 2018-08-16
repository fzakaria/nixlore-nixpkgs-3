From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Thu, 16 Aug 2018 20:02:27 +0000
Message-ID: <40618.c413667564@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-413667564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40618&attempt_id=cbf009c9-8126-4bcf-8b77-4e0562e1da96)

Attempted: g4py, geant4

Partial log (click to expand)
```
[ 72%] Building CXX object source/processes/CMakeFiles/G4processes.dir/hadronic/models/parton_string/hadronization/src/G4HadronBuilder.cc.o
[ 72%] Building CXX object source/processes/CMakeFiles/G4processes.dir/hadronic/models/parton_string/management/src/G4PomeronCrossSection.cc.o
[ 72%] Building CXX object source/processes/CMakeFiles/G4processes.dir/hadronic/models/parton_string/management/src/G4VSplitableHadron.cc.o
[ 72%] Building CXX object source/processes/CMakeFiles/G4processes.dir/hadronic/models/parton_string/management/src/G4VPartonStringModel.cc.o
[ 72%] Building CXX object source/processes/CMakeFiles/G4processes.dir/hadronic/models/parton_string/hadronization/src/G4FragmentingString.cc.o
[ 95%] Building CXX object source/visualization/management/CMakeFiles/G4vis_management.dir/src/G4VisCommandsTouchableSet.cc.o
building of '/nix/store/b5b0bcd2hk7awx150vpv1wnbxsragx48-geant4-10.4.1.drv' timed out after 3600 seconds
building of '/nix/store/zy2nsvmy3lij4njja2x4scvng3b6ymii-geant4-10.4.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wjbyyx9z82d9m0i7wa44yav7i6lnirgx-g4py-10.4.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b5b0bcd2hk7awx150vpv1wnbxsragx48-geant4-10.4.1.drv', '/nix/store/wjbyyx9z82d9m0i7wa44yav7i6lnirgx-g4py-10.4.1.drv' failed
```
