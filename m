From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Sat, 24 Nov 2018 11:23:18 +0000
Message-ID: <50835.c441360911@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441360911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=54b654e3-0e54-47ba-b4e3-b7309b5eac70)

Attempted: go_1_11

Partial log (click to expand)
```
cannot build derivation '/nix/store/d6g6xynq83insrjnvcd3dj8sfqj6rddz-developer_cmds-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bf8x5iq2lbgav7k2v452a5v64m05kfw8-libutil-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1z9sqwv3mikk694k9810bs1f8k4pn0rz-Librpcsvc-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/a0xnwpa1saryvrjs4zw0axxkz3x0im7s-top-osx-10.11.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/95hfh8gdalf99ax42ip38i8yhqjslix1-system_cmds-osx-10.11.6.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/kbra0aqb5plk8209ik17ikdcsjzz01pa-top-1003.1-2008.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k4zjq7z2rbcvi1970gyigzc8wkcdfksl-sysctl-1003.1-2008.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3z8kfmach5ybmi0x9hi6s1d3bbjf4gkb-procps-1003.1-2008.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/h4bpdhz46mrcbnn5328hpbjy7v29g2dv-go-1.11.2.drv': 11 dependencies couldn't be built
error: build of '/nix/store/h4bpdhz46mrcbnn5328hpbjy7v29g2dv-go-1.11.2.drv' failed
```
