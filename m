From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asyncio: move to own directory
Date: Sat, 10 Mar 2018 19:02:39 +0000
Message-ID: <36751.c372055968@nixpkgs.nixlore.dev>
In-Reply-To: <36751@nixpkgs.nixlore.dev>
References: <36751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36751#issuecomment-372055968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36751&attempt_id=14c15323-444f-471c-bdd1-f7b8a9079bcd)

Attempted: python36Packages.ws4py

Partial log (click to expand)
```
reading manifest file 'asyncio.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'asyncio.egg-info/SOURCES.txt'
running build_ext
Run tests in release mode
Skipping 'test_windows_events': Windows only
Skipping 'test_windows_utils': Windows only
building of '/nix/store/fhphgjfza21maylvfyawwmk35d5j91dy-python3.6-asyncio-3.4.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/w68dxbxwaawrgw440wvzdg0f23x909x7-python3.6-ws4py-0.4.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w68dxbxwaawrgw440wvzdg0f23x909x7-python3.6-ws4py-0.4.3.drv' failed
```
