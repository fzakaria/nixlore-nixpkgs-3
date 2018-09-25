From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blastem: init at 0.5.1
Date: Tue, 25 Sep 2018 03:00:39 +0000
Message-ID: <44956.c424191878@nixpkgs.nixlore.dev>
In-Reply-To: <44956@nixpkgs.nixlore.dev>
References: <44956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44956#issuecomment-424191878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44956&attempt_id=279c3d68-7792-4cff-946d-13875382fada)

Attempted: blastem

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
patching script interpreter paths in img2tiles.py
img2tiles.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python"
build flags: SHELL=/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash
/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash: /bin/echo: No such file or directory
Makefile:140: *** aarch64 is not a supported architecture.  Stop.
builder for '/nix/store/0a16d43ndmnyfd7m54prm5naycj4m2s7-blastem-0.5.1.drv' failed with exit code 2
error: build of '/nix/store/0a16d43ndmnyfd7m54prm5naycj4m2s7-blastem-0.5.1.drv' failed
```
