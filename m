From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadence: init at 0.9.0
Date: Sat, 04 Aug 2018 20:46:33 +0000
Message-ID: <44281.c410476593@nixpkgs.nixlore.dev>
In-Reply-To: <44281@nixpkgs.nixlore.dev>
References: <44281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44281#issuecomment-410476593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44281&attempt_id=cc7b62b6-f403-4e14-881a-9717de49f72e)

Attempted: cadence

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/nwycrl33g81zlgzl51xqv13s9kkh9k4j-qtwebkit-5.212-alpha-01-26-2018-dev/lib
patching script interpreter paths in /nix/store/nwycrl33g81zlgzl51xqv13s9kkh9k4j-qtwebkit-5.212-alpha-01-26-2018-dev
checking for references to /build in /nix/store/nwycrl33g81zlgzl51xqv13s9kkh9k4j-qtwebkit-5.212-alpha-01-26-2018-dev...
postPatchMkspecs
Moving /nix/store/jyh92j6dkrbpb505day6n31cpyjyd2d9-qtwebkit-5.212-alpha-01-26-2018/mkspecs to /nix/store/nwycrl33g81zlgzl51xqv13s9kkh9k4j-qtwebkit-5.212-alpha-01-26-2018-dev/mkspecs
rmdir: failed to remove '/nix/store/jyh92j6dkrbpb505day6n31cpyjyd2d9-qtwebkit-5.212-alpha-01-26-2018': Directory not empty
postPatchMkspecs
cannot build derivation '/nix/store/jj55b1fi41rj9hrkjd5fyb6g0h3zhdfh-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4zznh9v99id6f1hr8dqylhh4gfsqcf64-cadence.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4zznh9v99id6f1hr8dqylhh4gfsqcf64-cadence.drv' failed
```
