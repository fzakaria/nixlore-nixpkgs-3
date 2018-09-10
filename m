From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:26:16 +0000
Message-ID: <46488.c420048594@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420048594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=e3fe0925-1952-42f2-8789-fdba119d4307)

Attempted: python27Packages.pydub, python36Packages.pydub

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/r4iv16m1j4s1dmb37z25wlk3blqr948m-python3.6-pydub-0.22.1
checking for references to /build in /nix/store/r4iv16m1j4s1dmb37z25wlk3blqr948m-python3.6-pydub-0.22.1...
running install tests
...............................................................................................
----------------------------------------------------------------------
Ran 95 tests in 20.703s

OK
/nix/store/bpvf94lz034alqxy9cvkskizmjqvsiby-python2.7-pydub-0.22.1
/nix/store/r4iv16m1j4s1dmb37z25wlk3blqr948m-python3.6-pydub-0.22.1
```
