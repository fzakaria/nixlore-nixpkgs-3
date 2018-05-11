From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] pythonPackages.configobj: enable tests
Date: Fri, 11 May 2018 04:16:06 +0000
Message-ID: <40231.c388255047@nixpkgs.nixlore.dev>
In-Reply-To: <40231@nixpkgs.nixlore.dev>
References: <40231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40231#issuecomment-388255047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40231&attempt_id=5df24726-93d2-4512-9fc7-b1d62ce613b8)

Attempted: python2Packages.configobj, python3Packages.configobj

Partial log (click to expand)
```
collected 71 items / 1 deselected

tests/test_configobj.py ................................................ [ 68%]
.............                                                            [ 87%]
tests/test_validate.py ...                                               [ 91%]
tests/test_validate_errors.py ......                                     [100%]

=================== 70 passed, 1 deselected in 0.26 seconds ====================
/nix/store/mpmhisj7kqk7g5gp3xkcbv4vqsilxv3q-python2.7-configobj-5.0.6
/nix/store/q1wnw4rls3rwgygv199qqb6rch0spz08-python3.6-configobj-5.0.6
```
