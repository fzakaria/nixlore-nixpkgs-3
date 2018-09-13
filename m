From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages: fix some broken builds
Date: Thu, 13 Sep 2018 17:43:36 +0000
Message-ID: <46608.c421092167@nixpkgs.nixlore.dev>
In-Reply-To: <46608@nixpkgs.nixlore.dev>
References: <46608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46608#issuecomment-421092167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46608&attempt_id=d899a7a7-9a11-4af7-b7c3-1667f27f607d)

Attempted: python27Packages.nilearn, python36Packages.nilearn

Partial log (click to expand)
```
nilearn/input_data/nifti_spheres_masker.py     116     92    21%
nilearn/masking.py                             196     39    80%
nilearn/signal.py                              169     55    67%
nilearn/version.py                              25      8    68%
----------------------------------------------------------------
TOTAL                                         4009   2433    39%
----------------------------------------------------------------------
Ran 161 tests in 6.086s

OK
```
