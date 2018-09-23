From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyjet: init at 1.3.0
Date: Sun, 23 Sep 2018 20:35:32 +0000
Message-ID: <47243.c423845936@nixpkgs.nixlore.dev>
In-Reply-To: <47243@nixpkgs.nixlore.dev>
References: <47243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47243#issuecomment-423845936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47243&attempt_id=c5010fde-37ca-46ac-aa4e-e2cc607d71ed)

Attempted: python27Packages.pyjet, python36Packages.pyjet

Partial log (click to expand)
```
writing manifest file 'pyjet.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-x86_64-3.6/pyjet/_libpyjet.cpython-36m-x86_64-linux-gnu.so -> pyjet

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/6gv1bvg2kdnsy2c26ik9fmqfpyg5h6n3-python2.7-pyjet-1.3.0
/nix/store/nn499a0c50jasv4894m71g0qy40q9krs-python3.6-pyjet-1.3.0
```
