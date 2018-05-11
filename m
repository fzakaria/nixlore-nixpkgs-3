From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] pythonPackages.configobj: enable tests
Date: Fri, 11 May 2018 04:16:29 +0000
Message-ID: <40231.c388255096@nixpkgs.nixlore.dev>
In-Reply-To: <40231@nixpkgs.nixlore.dev>
References: <40231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40231#issuecomment-388255096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40231&attempt_id=15073c0e-e174-4441-9ad5-07e057a9f13c)

Attempted: python2Packages.configobj, python3Packages.configobj

Partial log (click to expand)
```
collected 71 items / 1 deselected

tests/test_configobj.py ................................................ [ 68%]
.............                                                            [ 87%]
tests/test_validate.py ...                                               [ 91%]
tests/test_validate_errors.py ......                                     [100%]

=================== 70 passed, 1 deselected in 1.84 seconds ====================
/nix/store/qm4sfj8v81npk9924waxpiihblh83z02-python2.7-configobj-5.0.6
/nix/store/ajw61kl88biay4jwnz8ppvfa9zx4dlhg-python3.6-configobj-5.0.6
```
