From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nilearn: disable still failing tests
Date: Wed, 19 Sep 2018 21:38:52 +0000
Message-ID: <46918.c422967547@nixpkgs.nixlore.dev>
In-Reply-To: <46918@nixpkgs.nixlore.dev>
References: <46918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46918#issuecomment-422967547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46918&attempt_id=b71dd8f5-58ac-4671-9786-c477654329f5)

Attempted: python27Packages.nilearn, python36Packages.nilearn

Partial log (click to expand)
```
nilearn/signal.py                              169     67    60%
nilearn/version.py                              25      8    68%
----------------------------------------------------------------
TOTAL                                         4009   2445    39%
----------------------------------------------------------------------
Ran 159 tests in 62.230s

OK
/nix/store/52grv3m10jp8vyyzk5kaz9fw36nlnc2l-python2.7-nilearn-0.4.2
/nix/store/s1iz6wg8x132bzx0mv4h5jcczm76nd3a-python3.6-nilearn-0.4.2
```
