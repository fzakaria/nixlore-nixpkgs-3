From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 4.0.1 -> 4.0.2
Date: Tue, 16 Oct 2018 05:07:30 +0000
Message-ID: <48511.c430102415@nixpkgs.nixlore.dev>
In-Reply-To: <48511@nixpkgs.nixlore.dev>
References: <48511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48511#issuecomment-430102415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48511&attempt_id=8d38a07a-2c52-422c-881e-e293d1e1dceb)

Attempted: gmsh

Partial log (click to expand)
```
../configure: line 484: can't create lib/Makefile: nonexistent directory
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/m6llsl31vkhkhxfy055m44444nz9s9ki-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/jx60dgkrq4wzcs3q604qw0wq3qzy1va7-atlas-3.10.3.drv' failed with exit code 1
cannot build derivation '/nix/store/3lfkwakrbhagjwx699kw1k0mynv4x807-liblapack-3.8.0.drv': 1 dependencies couldn't be built
100 12.1M  100 12.1M    0     0   645k      0  0:00:19  0:00:19 --:--:--  639k
cannot build derivation '/nix/store/v40vv5sn8kn5krdjpwwmf5smf1nizxv5-gmsh-4.0.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/v40vv5sn8kn5krdjpwwmf5smf1nizxv5-gmsh-4.0.2.drv' failed
```
