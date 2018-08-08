From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.singledispatch: move expression
Date: Wed, 08 Aug 2018 09:00:25 +0000
Message-ID: <44654.c411337366@nixpkgs.nixlore.dev>
In-Reply-To: <44654@nixpkgs.nixlore.dev>
References: <44654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44654#issuecomment-411337366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44654&attempt_id=876c08a0-026c-47db-9d0c-17604cd87f09)

Attempted: python2.pkgs.singledispatch, python3.pkgs.singledispatch

Partial log (click to expand)
```
reading manifest template 'MANIFEST.in'
writing manifest file 'singledispatch.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.001s

OK
/nix/store/54nmk0nlbm15vqbrijj3fzkwiplyfk59-python2.7-singledispatch-3.4.0.3
/nix/store/ygl29bxccx0m4svxhnl05bdbfdaws4pg-python3.6-singledispatch-3.4.0.3
```
