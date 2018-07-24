From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: init ephemeral_port_reserve at v1.1.0
Date: Tue, 24 Jul 2018 04:24:40 +0000
Message-ID: <44036.c407276828@nixpkgs.nixlore.dev>
In-Reply-To: <44036@nixpkgs.nixlore.dev>
References: <44036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44036#issuecomment-407276828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44036&attempt_id=72c7e7b0-24c5-4b34-aac0-20eb9438bade)

Attempted: python2.pkgs.ephemeral_port_reserve, python3.pkgs.ephemeral_port_reserve

Partial log (click to expand)
```
reading manifest file 'ephemeral_port_reserve.egg-info/SOURCES.txt'
writing manifest file 'ephemeral_port_reserve.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/6pdqvwb3536vg1yivd1kyvv09ww3zwz4-python2.7-ephemeral_port_reserve-1.1.0
/nix/store/gnz3bwv9vj596jb8n11s0k9lg84aw4gx-python3.6-ephemeral_port_reserve-1.1.0
```
