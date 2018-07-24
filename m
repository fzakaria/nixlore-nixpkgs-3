From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: init ephemeral_port_reserve at v1.1.0
Date: Tue, 24 Jul 2018 04:26:38 +0000
Message-ID: <44036.c407277071@nixpkgs.nixlore.dev>
In-Reply-To: <44036@nixpkgs.nixlore.dev>
References: <44036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44036#issuecomment-407277071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44036&attempt_id=84a3ff91-a8f1-45d5-ade3-2ea5b4bbcd12)

Attempted: python2.pkgs.ephemeral_port_reserve, python3.pkgs.ephemeral_port_reserve

Partial log (click to expand)
```
reading manifest file 'ephemeral_port_reserve.egg-info/SOURCES.txt'
writing manifest file 'ephemeral_port_reserve.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/glb5k075n8yimxwixfn0ghg0ajrqi28k-python2.7-ephemeral_port_reserve-1.1.0
/nix/store/lpd22n36c7f8nx6dvr9cgjgazi2dj5vz-python3.6-ephemeral_port_reserve-1.1.0
```
