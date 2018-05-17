From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Thu, 17 May 2018 17:58:51 +0000
Message-ID: <40618.c389955260@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-389955260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40618&attempt_id=ebd2457a-87b8-4e6c-8f21-03ba3646732a)

Attempted: g4py, geant4

Partial log (click to expand)
```
-- Installing: /nix/store/1ni7mmqmfkk059k6fmy9bgxf649m05vy-geant4-10.4.1/include/Geant4/G4N14GEMChannel.hh
-- Installing: /nix/store/1ni7mmqmfkk059k6fmy9bgxf649m05vy-geant4-10.4.1/include/Geant4/G4Be12GEMChannel.hh
-- Installing: /nix/store/1ni7mmqmfkk059k6fmy9bgxf649m05vy-geant4-10.4.1/include/Geant4/G4N15GEMChannel.hh
-- Installing: /nix/store/1ni7mmqmfkk059k6fmy9bgxf649m05vy-geant4-10.4.1/include/Geant4/G4N16GEMChannel.hh
-- Installing: /nix/store/1ni7mmqmfkk059k6fmy9bgxf649m05vy-geant4-10.4.1/include/Geant4/G4Be12GEMProbability.hh
-- Installing: /nix/store/1ni7mmqmfkk059k6fmy9bgxf649m05vy-geant4-10.4.1/include/Geant4/G4N17GEMChannel.hh
-- Installing: /nix/store/1ni7mmqmfkk059k6fmy9bgxf649m05vy-geant4-10.4.1/include/Geant4/G4Be7GEMChannel.hh
building of '/nix/store/shf98ifzx5y66hmv1xa88i1nq04p0bjx-geant4-10.4.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/0rh0p5kicvmngkrfdqzab1d5srsw28x7-g4py-10.4.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0i3jx02b0gljhph8l4p2qzfinn4sfs5g-geant4-10.4.1.drv', '/nix/store/0rh0p5kicvmngkrfdqzab1d5srsw28x7-g4py-10.4.1.drv' failed
```
