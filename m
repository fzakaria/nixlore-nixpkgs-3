From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pants: fix build
Date: Tue, 11 Sep 2018 21:17:14 +0000
Message-ID: <46545.c420428584@nixpkgs.nixlore.dev>
In-Reply-To: <46545@nixpkgs.nixlore.dev>
References: <46545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46545#issuecomment-420428584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46545&attempt_id=c323d5ec-2c84-4062-aea4-a0cb9b338677)

Attempted: pants

Partial log (click to expand)
```
reading manifest file 'src/pantsbuild.pants.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'src/pantsbuild.pants.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/zj936xz0p8r34cdkfr9sf4yc74wr9hdz-pantsbuild.pants-1.7.0
```
