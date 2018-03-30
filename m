From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Fri, 30 Mar 2018 16:19:38 +0000
Message-ID: <34980.c377561283@nixpkgs.nixlore.dev>
In-Reply-To: <34980@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#issuecomment-377561283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34980&attempt_id=9ebf2188-c7d6-419d-b436-229ce50a4f07)

Attempted: python2.pkgs.dkimpy, python3.pkgs.dkimpy

Partial log (click to expand)
```
installing
/build/dkimpy-0.7.1/dist /build/dkimpy-0.7.1
Processing ./dkimpy-0.7.1-py3-none-any.whl
Installing collected packages: dkimpy
Successfully installed dkimpy-0.7.1
/build/dkimpy-0.7.1
rm: missing operand
Try 'rm --help' for more information.
builder for '/nix/store/rgvss9zla4rcnn2fnhqvnvks107af778-python3.6-dkimpy-0.7.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/rgvss9zla4rcnn2fnhqvnvks107af778-python3.6-dkimpy-0.7.1.drv' failed
```
