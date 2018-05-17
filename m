From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Thu, 17 May 2018 16:59:27 +0000
Message-ID: <40618.c389937404@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-389937404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40618&attempt_id=c94e0d26-f5d9-458f-9ab2-25f932914c34)

Attempted: g4py, geant4

Partial log (click to expand)
```


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-geant4-10.4.1.drv-0/geant4.10.04.p01/build/CMakeFiles/CMakeOutput.log".
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-geant4-10.4.1.drv-1/geant4.10.04.p01/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/a5idwipw91w29wb9z6lwpx5r5z4qf259-geant4-10.4.1.drv' failed with exit code 1
builder for '/nix/store/gyc7v6p2hp38nbjjpsd1cnz7snvjmq1c-geant4-10.4.1.drv' failed with exit code 1
cannot build derivation '/nix/store/p2ld9vqy7gp3v01977fmm7y2ki75m12r-g4py-10.4.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gyc7v6p2hp38nbjjpsd1cnz7snvjmq1c-geant4-10.4.1.drv', '/nix/store/p2ld9vqy7gp3v01977fmm7y2ki75m12r-g4py-10.4.1.drv' failed
```
