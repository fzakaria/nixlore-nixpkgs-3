From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.astral: 1.6.1 -> 1.7.1
Date: Fri, 09 Nov 2018 08:26:19 +0000
Message-ID: <49998.c437285817@nixpkgs.nixlore.dev>
In-Reply-To: <49998@nixpkgs.nixlore.dev>
References: <49998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49998#issuecomment-437285817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49998&attempt_id=deb5169d-e1ac-475a-a689-4344fed9c627)

Attempted: python36Packages.astral

Partial log (click to expand)
```
src/test/test_GoldenBlue.py ....                                         [ 50%]
src/test/test_Location.py ..........................                     [ 73%]
src/test/test_Moon.py ....                                               [ 76%]
src/test/test_Repr.py ...                                                [ 79%]
src/test/test_Sun.py ...................                                 [ 96%]
src/test/test_UnicodeLiteral.py ....                                     [100%]

=================== 112 passed, 1 deselected in 2.30 seconds ===================
pytestcachePhase
/nix/store/b3x55izn0z9aak5yhzx3rncqwzc3248n-python3.6-astral-1.7.1
```
