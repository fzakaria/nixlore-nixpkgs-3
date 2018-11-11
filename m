From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.1.0 -> 1.1.2
Date: Sun, 11 Nov 2018 10:20:30 +0000
Message-ID: <50226.c437658141@nixpkgs.nixlore.dev>
In-Reply-To: <50226@nixpkgs.nixlore.dev>
References: <50226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50226#issuecomment-437658141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50226&attempt_id=c52bcf7a-8ded-4878-8c70-8d6a022b9cda)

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
builder for '/nix/store/khfhajnq8bgprc1iv7lhl9vlncrs7is5-handbrake-1.1.2.drv' failed with exit code 2
error: build of '/nix/store/khfhajnq8bgprc1iv7lhl9vlncrs7is5-handbrake-1.1.2.drv' failed
```
