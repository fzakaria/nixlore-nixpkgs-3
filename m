From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.nipy: 0.4.0 -> 0.4.2
Date: Wed, 24 Oct 2018 10:23:36 +0000
Message-ID: <48973.c432601441@nixpkgs.nixlore.dev>
In-Reply-To: <48973@nixpkgs.nixlore.dev>
References: <48973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48973#issuecomment-432601441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48973&attempt_id=b3ff818d-f6b2-4f5c-a8c6-c69ef8d533f3)

Attempted: python27Packages.nipy

Partial log (click to expand)
```
shrinking /nix/store/jpcn3ih8j89i4k0111d8yrl1m67mb9h6-python2.7-nipy-0.4.2/lib/python2.7/site-packages/nipy/algorithms/registration/_registration.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jpcn3ih8j89i4k0111d8yrl1m67mb9h6-python2.7-nipy-0.4.2/lib  /nix/store/jpcn3ih8j89i4k0111d8yrl1m67mb9h6-python2.7-nipy-0.4.2/bin
patching script interpreter paths in /nix/store/jpcn3ih8j89i4k0111d8yrl1m67mb9h6-python2.7-nipy-0.4.2
checking for references to /build in /nix/store/jpcn3ih8j89i4k0111d8yrl1m67mb9h6-python2.7-nipy-0.4.2...
wrapping `/nix/store/jpcn3ih8j89i4k0111d8yrl1m67mb9h6-python2.7-nipy-0.4.2/bin/nipy_diagnose'...
wrapping `/nix/store/jpcn3ih8j89i4k0111d8yrl1m67mb9h6-python2.7-nipy-0.4.2/bin/nipy_4d_realign'...
wrapping `/nix/store/jpcn3ih8j89i4k0111d8yrl1m67mb9h6-python2.7-nipy-0.4.2/bin/nipy_tsdiffana'...
wrapping `/nix/store/jpcn3ih8j89i4k0111d8yrl1m67mb9h6-python2.7-nipy-0.4.2/bin/nipy_4dto3d'...
wrapping `/nix/store/jpcn3ih8j89i4k0111d8yrl1m67mb9h6-python2.7-nipy-0.4.2/bin/nipy_3dto4d'...
```
