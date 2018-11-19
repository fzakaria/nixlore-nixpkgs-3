From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.magic-wormhole: 0.10.5 -> 0.11.2
Date: Mon, 19 Nov 2018 03:48:00 +0000
Message-ID: <50634.c439763561@nixpkgs.nixlore.dev>
In-Reply-To: <50634@nixpkgs.nixlore.dev>
References: <50634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50634#issuecomment-439763561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50634&attempt_id=da0d1511-2ec5-4d0f-853d-0d07d2928098)

Attempted: pythonPackages.magic-wormhole, python3Packages.magic-wormhole

Partial log (click to expand)
```
installing
/build/autobahn-18.8.2/dist /build/autobahn-18.8.2
Processing ./autobahn-18.8.2-py2.py3-none-any.whl
Collecting txaio>=18.8.1 (from autobahn==18.8.2)
  Could not find a version that satisfies the requirement txaio>=18.8.1 (from autobahn==18.8.2) (from versions: )
No matching distribution found for txaio>=18.8.1 (from autobahn==18.8.2)
builder for '/nix/store/icsf7hsxqwlnrix1b87m2nl9gdv5aj89-python3.6-autobahn-18.8.2.drv' failed with exit code 1
cannot build derivation '/nix/store/0sdii6lpdp0asij82qbr3xm1gpb3r4lh-python3.6-magic-wormhole-mailbox-server-0.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2w9mzq24jm91ya633lc4pvl55ly8vrby-python3.6-magic-wormhole-0.11.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/2w9mzq24jm91ya633lc4pvl55ly8vrby-python3.6-magic-wormhole-0.11.2.drv', '/nix/store/ylz9753axvqpa8lhlbni7i1kjsvk29q0-python2.7-magic-wormhole-0.11.2.drv' failed
```
