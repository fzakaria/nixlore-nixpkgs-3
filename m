From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] focuswriter: 1.6.10 -> 1.6.11
Date: Sun, 01 Apr 2018 10:35:17 +0000
Message-ID: <38293.c377777648@nixpkgs.nixlore.dev>
In-Reply-To: <38293@nixpkgs.nixlore.dev>
References: <38293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38293#issuecomment-377777648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38293&attempt_id=9bee4a8a-0460-46ff-9546-d5975abae149)

Attempted: focuswriter

Partial log (click to expand)
```
unpacking sources
unpacking source archive /nix/store/kfwj6i554fwblcdj3br1sidv32criv24-focuswriter-1.6.11-src.tar.bz2
source root is focuswriter-1.6.11
setting SOURCE_DATE_EPOCH to timestamp 1522416713 of file focuswriter-1.6.11/windows_deploy.bat
patching sources
configuring
Info: creating stash file /private/tmp/nix-build-focuswriter-1.6.11.drv-0/focuswriter-1.6.11/.qmake.stash
Project ERROR: Unknown module(s) in QT: macextras
builder for '/nix/store/9safldyh8ki7qskl5znfkrarz6vn3c9z-focuswriter-1.6.11.drv' failed with exit code 3
[31;1merror:[0m build of '/nix/store/9safldyh8ki7qskl5znfkrarz6vn3c9z-focuswriter-1.6.11.drv' failed
```
