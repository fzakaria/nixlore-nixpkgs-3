From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Fri, 30 Mar 2018 16:16:19 +0000
Message-ID: <34980.c377560474@nixpkgs.nixlore.dev>
In-Reply-To: <34980@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#issuecomment-377560474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34980&attempt_id=ae56971a-6881-4dee-9f53-de717b09e156)

Attempted: python2.pkgs.dkimpy, python3.pkgs.dkimpy

Partial log (click to expand)
```
installing
/tmp/nix-build-python3.6-dkimpy-0.7.1.drv-0/dkimpy-0.7.1/dist /tmp/nix-build-python3.6-dkimpy-0.7.1.drv-0/dkimpy-0.7.1
Processing ./dkimpy-0.7.1-py3-none-any.whl
Installing collected packages: dkimpy
Successfully installed dkimpy-0.7.1
/tmp/nix-build-python3.6-dkimpy-0.7.1.drv-0/dkimpy-0.7.1
rm: missing operand
Try 'rm --help' for more information.
builder for ‘/nix/store/ps51wdk4z0sc8r6b16jkxya00jfll9g6-python3.6-dkimpy-0.7.1.drv’ failed with exit code 1
error: build of ‘/nix/store/ps51wdk4z0sc8r6b16jkxya00jfll9g6-python3.6-dkimpy-0.7.1.drv’ failed
```
