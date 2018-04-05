From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Thu, 05 Apr 2018 10:05:22 +0000
Message-ID: <30473.c378885185@nixpkgs.nixlore.dev>
In-Reply-To: <30473@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#issuecomment-378885185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30473&attempt_id=a57edabf-39d4-4155-bb35-cf44e5ddf2bf)

Attempted: python3Packages.pybindgen, python3Packages.pygccxml, castxml

Partial log (click to expand)
```
writing manifest file 'PyBindGen.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.001s

OK
/nix/store/qs0nh9vczw5l2iivhs29ng86rj17d3xi-python3.6-PyBindGen-0.18.0
/nix/store/hhcxwhznf58k1cfkygq0plp4lsv6bvl3-python3.6-pygccxml-1.9.1
/nix/store/sik3875plq6pb8vd4gkja3w4j5ig1975-CastXML-20180403
```
