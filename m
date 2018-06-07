From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ats2: 0.3.9 -> 0.3.11
Date: Thu, 07 Jun 2018 13:23:06 +0000
Message-ID: <41610.c395418372@nixpkgs.nixlore.dev>
In-Reply-To: <41610@nixpkgs.nixlore.dev>
References: <41610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41610#issuecomment-395418372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41610&attempt_id=2e144303-c8a3-473e-8827-df7fa4190195)

Attempted: ats2

Partial log (click to expand)
```
shrinking /nix/store/b9knrdmfv99yk67w4xccmxsg3n5fxqvi-ats2-0.3.11/lib/ats2-postiats-0.3.11/bin/patsopt
shrinking /nix/store/b9knrdmfv99yk67w4xccmxsg3n5fxqvi-ats2-0.3.11/lib/ats2-postiats-0.3.11/bin/myatscc
shrinking /nix/store/b9knrdmfv99yk67w4xccmxsg3n5fxqvi-ats2-0.3.11/lib/ats2-postiats-0.3.11/bin/patscc
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9knrdmfv99yk67w4xccmxsg3n5fxqvi-ats2-0.3.11/lib  /nix/store/b9knrdmfv99yk67w4xccmxsg3n5fxqvi-ats2-0.3.11/bin
patching script interpreter paths in /nix/store/b9knrdmfv99yk67w4xccmxsg3n5fxqvi-ats2-0.3.11
/nix/store/b9knrdmfv99yk67w4xccmxsg3n5fxqvi-ats2-0.3.11/bin/patsopt: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/b9knrdmfv99yk67w4xccmxsg3n5fxqvi-ats2-0.3.11/bin/myatscc: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/b9knrdmfv99yk67w4xccmxsg3n5fxqvi-ats2-0.3.11/bin/patscc: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/b9knrdmfv99yk67w4xccmxsg3n5fxqvi-ats2-0.3.11...
```
