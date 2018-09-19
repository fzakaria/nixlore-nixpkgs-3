From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nilearn: disable still failing tests
Date: Wed, 19 Sep 2018 21:37:24 +0000
Message-ID: <46918.c422967164@nixpkgs.nixlore.dev>
In-Reply-To: <46918@nixpkgs.nixlore.dev>
References: <46918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46918#issuecomment-422967164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46918&attempt_id=b8092b86-98b1-42a9-b701-e8cc58a6d383)

Attempted: python27Packages.nilearn, python36Packages.nilearn

Partial log (click to expand)
```
nilearn/input_data/nifti_spheres_masker.py     116     92    21%
nilearn/masking.py                             196     39    80%
nilearn/signal.py                              169     67    60%
nilearn/version.py                              25      8    68%
----------------------------------------------------------------
TOTAL                                         4009   2445    39%
----------------------------------------------------------------------
Ran 159 tests in 6.068s

OK
```
