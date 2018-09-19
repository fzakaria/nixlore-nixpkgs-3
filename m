From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nilearn: disable still failing tests
Date: Wed, 19 Sep 2018 21:37:32 +0000
Message-ID: <46918.c422967194@nixpkgs.nixlore.dev>
In-Reply-To: <46918@nixpkgs.nixlore.dev>
References: <46918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46918#issuecomment-422967194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46918&attempt_id=05d4a8ea-46d2-486f-9b47-ace2e7630656)

Attempted: python27Packages.nilearn, python36Packages.nilearn

Partial log (click to expand)
```
nilearn/signal.py                              169     67    60%
nilearn/version.py                              25      8    68%
----------------------------------------------------------------
TOTAL                                         4009   2445    39%
----------------------------------------------------------------------
Ran 159 tests in 7.450s

OK
/nix/store/anc6f6qinxqvjc2d73myc9drb1zawvbz-python2.7-nilearn-0.4.2
/nix/store/cfj58b4ci7dmpwpz51bvyfrf2l03ds5f-python3.6-nilearn-0.4.2
```
