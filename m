From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck: use upstream version convention
Date: Sun, 18 Nov 2018 09:18:29 +0000
Message-ID: <50566.c439678600@nixpkgs.nixlore.dev>
In-Reply-To: <50566@nixpkgs.nixlore.dev>
References: <50566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50566#issuecomment-439678600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50566&attempt_id=837f9e52-80c2-4f23-9ef9-54529764705b)

Attempted: buck

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4v1ig7zgz05lrnm9b8bs0wznnahx7sfp-buck-2017.10.01.01
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4v1ig7zgz05lrnm9b8bs0wznnahx7sfp-buck-2017.10.01.01/bin
patching script interpreter paths in /nix/store/4v1ig7zgz05lrnm9b8bs0wznnahx7sfp-buck-2017.10.01.01
/nix/store/4v1ig7zgz05lrnm9b8bs0wznnahx7sfp-buck-2017.10.01.01/bin/.buck-wrapped: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python2.7"
/nix/store/4v1ig7zgz05lrnm9b8bs0wznnahx7sfp-buck-2017.10.01.01/bin/.buckd-wrapped: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/4v1ig7zgz05lrnm9b8bs0wznnahx7sfp-buck-2017.10.01.01...
/nix/store/4v1ig7zgz05lrnm9b8bs0wznnahx7sfp-buck-2017.10.01.01
```
