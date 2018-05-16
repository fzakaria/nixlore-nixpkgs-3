From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Wed, 16 May 2018 22:16:43 +0000
Message-ID: <40618.c389683395@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-389683395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40618&attempt_id=04815848-a4bc-4462-b090-b14f00a6766f)

Attempted: g4py, geant4

Partial log (click to expand)
```


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-geant4-10.4.1.drv-0/geant4.10.04.p01/build/CMakeFiles/CMakeOutput.log".
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-geant4-10.4.1.drv-1/geant4.10.04.p01/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/xy2hsflzjln6ykf76h5xrva2bsdgarh5-geant4-10.4.1.drv' failed with exit code 1
cannot build derivation '/nix/store/3dc8fc63vy798yncidn29sanscknv92f-g4py-10.4.1.drv': 1 dependencies couldn't be built
builder for '/nix/store/hgwqzbbscmhqaxqc8q07qr8a74wyvnzj-geant4-10.4.1.drv' failed with exit code 1
error: build of '/nix/store/3dc8fc63vy798yncidn29sanscknv92f-g4py-10.4.1.drv', '/nix/store/hgwqzbbscmhqaxqc8q07qr8a74wyvnzj-geant4-10.4.1.drv' failed
```
