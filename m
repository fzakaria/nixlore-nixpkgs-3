From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.1.0 -> 1.1.2
Date: Thu, 01 Nov 2018 16:39:03 +0000
Message-ID: <49551.c435102503@nixpkgs.nixlore.dev>
In-Reply-To: <49551@nixpkgs.nixlore.dev>
References: <49551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49551#issuecomment-435102503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49551&attempt_id=b3c93e84-49df-46b0-9d93-85c1e35ef3b8)

Attempted: handbrake

Partial log (click to expand)
```
mv -f .deps/hb-backend.Tpo .deps/hb-backend.Po
mv -f .deps/callbacks.Tpo .deps/callbacks.Po
make[3]: Leaving directory '/build/HandBrake-1.1.2/build/gtk/src'
make[2]: *** [Makefile:450: all-recursive] Error 1
make[2]: Leaving directory '/build/HandBrake-1.1.2/build/gtk'
make[1]: *** [Makefile:382: all] Error 2
make[1]: Leaving directory '/build/HandBrake-1.1.2/build/gtk'
make: *** [../gtk/module.rules:26: gtk.build] Error 2
builder for '/nix/store/xfnbv43gvpx3cqlrjcpa4zr5d6y4v0h3-handbrake-1.1.2.drv' failed with exit code 2
error: build of '/nix/store/xfnbv43gvpx3cqlrjcpa4zr5d6y4v0h3-handbrake-1.1.2.drv' failed
```
