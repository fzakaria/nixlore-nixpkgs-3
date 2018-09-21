From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dependency-injector: 3.13.1 -> 3.13.2
Date: Fri, 21 Sep 2018 17:40:12 +0000
Message-ID: <47139.c423616967@nixpkgs.nixlore.dev>
In-Reply-To: <47139@nixpkgs.nixlore.dev>
References: <47139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47139#issuecomment-423616967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47139&attempt_id=24e652ab-f110-4912-a1c8-8aacae9e037d)

Attempted: python27Packages.dependency-injector, python36Packages.dependency-injector

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/rxhhdkrllkskfp66hgi1274c89vdc559-python3.6-dependency-injector-3.13.2
checking for references to /build in /nix/store/rxhhdkrllkskfp66hgi1274c89vdc559-python3.6-dependency-injector-3.13.2...
running install tests
.............................................................................................................................................................................................................................................................................................................................................................................................................
----------------------------------------------------------------------
Ran 397 tests in 0.117s

OK
/nix/store/jmqxw59v5l28qhizqri12r1ggyx4bbw0-python2.7-dependency-injector-3.13.2
/nix/store/rxhhdkrllkskfp66hgi1274c89vdc559-python3.6-dependency-injector-3.13.2
```
