From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dependency-injector: 3.13.1 -> 3.13.2
Date: Fri, 21 Sep 2018 18:05:59 +0000
Message-ID: <47139.c423624223@nixpkgs.nixlore.dev>
In-Reply-To: <47139@nixpkgs.nixlore.dev>
References: <47139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47139#issuecomment-423624223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47139&attempt_id=a8daa071-a1fe-4037-8430-c4e44d184d34)

Attempted: python27Packages.dependency-injector, python36Packages.dependency-injector

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3lrs1z4sdvqyrxkgnl822j2zlp0w6416-python3.6-dependency-injector-3.13.2
checking for references to /build in /nix/store/3lrs1z4sdvqyrxkgnl822j2zlp0w6416-python3.6-dependency-injector-3.13.2...
running install tests
.............................................................................................................................................................................................................................................................................................................................................................................................................
----------------------------------------------------------------------
Ran 397 tests in 0.173s

OK
/nix/store/ndlrv1pkxqrhia76i3ih21kffbg7sfaf-python2.7-dependency-injector-3.13.2
/nix/store/3lrs1z4sdvqyrxkgnl822j2zlp0w6416-python3.6-dependency-injector-3.13.2
```
