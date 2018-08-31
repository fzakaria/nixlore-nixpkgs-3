From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blastem: init at 0.5.1
Date: Fri, 31 Aug 2018 04:14:52 +0000
Message-ID: <44956.c417547485@nixpkgs.nixlore.dev>
In-Reply-To: <44956@nixpkgs.nixlore.dev>
References: <44956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44956#issuecomment-417547485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44956&attempt_id=5bb9d64e-9988-4d99-8a37-0c7e3960e2f1)

Attempted: blastem

Partial log (click to expand)
```
setting SOURCE_DATE_EPOCH to timestamp 1504081324 of file blastem-3d48cb0c28be/ztestrun.c
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
/bin/sh: /bin/echo: not found
Makefile:140: *** aarch64 is not a supported architecture.  Stop.
builder for '/nix/store/08960nbvfkn8ddj7dcsz5f9hgnsi25l2-blastem-0.5.1.drv' failed with exit code 2
error: build of '/nix/store/08960nbvfkn8ddj7dcsz5f9hgnsi25l2-blastem-0.5.1.drv' failed
```
